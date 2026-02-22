import 'dart:math';

import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import '../../models/faction.dart';
import '../../models/mission.dart';
import '../../models/tower.dart';
import '../../models/upgrade_node.dart';
import '../systems/targeting_system.dart';
import 'enemy_component.dart';
import 'projectile_component.dart';

class TowerComponent extends CircleComponent {
  TowerComponent({
    required this.definition,
    required this.gridCoord,
    required Vector2 center,
    required this.tileSize,
    required this.spriteAssetPath,
    required this.projectileSpriteAssetPath,
    required this.onFire,
    required this.targetingStrategy,
  }) : _currentNodeId = definition.upgradeRoot.id,
       super(
         radius: 14,
         paint: Paint()..color = _colorFromHex(definition.placeholderColor),
         position: center,
         anchor: Anchor.center,
       ) {
    for (final node in definition.upgradeNodes) {
      _nodes[node.id] = node;
    }
  }

  final TowerDefinition definition;
  final TargetingStrategy targetingStrategy;
  final GridCoord gridCoord;
  final double tileSize;
  final String? spriteAssetPath;
  final String? projectileSpriteAssetPath;
  final void Function(ProjectileComponent projectile) onFire;

  final Map<String, UpgradeNode> _nodes = <String, UpgradeNode>{};
  String _currentNodeId;
  Sprite? _sprite;

  double _cooldown = 0;
  EnemyComponent? _lastTarget;
  double _rampMultiplier = 1;
  int investedGold = 0;

  String get currentNodeId => _currentNodeId;

  UpgradeNode get currentNode =>
      _nodes[_currentNodeId] ?? definition.upgradeRoot;

  List<UpgradeNode> get availableUpgrades {
    return currentNode.childNodeIds
        .map((id) => _nodes[id])
        .whereType<UpgradeNode>()
        .toList(growable: false);
  }

  bool get canUpgrade => availableUpgrades.isNotEmpty;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    final path = spriteAssetPath;
    if (path == null) {
      return;
    }
    try {
      _sprite = await Sprite.load(path);
    } catch (_) {
      _sprite = null;
    }
  }

  bool upgrade(String nodeId) {
    if (!currentNode.childNodeIds.contains(nodeId)) {
      return false;
    }
    _currentNodeId = nodeId;
    paint.color = _colorFromHex(
      definition.placeholderColor,
    ).withValues(alpha: min(1, 0.8 + (currentNode.tier * 0.06)));
    return true;
  }

  int get totalInvestedGold {
    var total = definition.baseCost;
    UpgradeNode node = definition.upgradeRoot;
    final visited = <String>{node.id};
    while (_currentNodeId != node.id) {
      final next = node.childNodeIds
          .map((id) => _nodes[id])
          .whereType<UpgradeNode>()
          .firstWhere((child) {
            if (child.id == _currentNodeId) {
              return true;
            }
            return _isAncestor(child.id, _currentNodeId);
          }, orElse: () => node);
      if (next.id == node.id || visited.contains(next.id)) {
        break;
      }
      total += next.goldCost;
      node = next;
      visited.add(node.id);
    }

    return total;
  }

  bool _isAncestor(String startId, String targetId) {
    var cursor = _nodes[targetId];
    while (cursor != null) {
      if (cursor.parentNodeId == startId) {
        return true;
      }
      cursor = cursor.parentNodeId == null
          ? null
          : _nodes[cursor.parentNodeId!];
    }
    return false;
  }

  double get range => _scaledStat('range', fallback: 2.8);

  double get damage => _scaledStat('damage', fallback: 6);

  double get fireRate => _scaledStat('fireRate', fallback: 1);

  double get projectileSpeed => _scaledStat('projectileSpeed', fallback: 8);

  String? get specialMechanic => currentNode.specialMechanic;

  double _scaledStat(String key, {required double fallback}) {
    double value = definition.baseStats[key] ?? fallback;

    UpgradeNode? cursor = _nodes[_currentNodeId];
    while (cursor != null) {
      final modifier = cursor.statModifiers[key];
      if (modifier != null) {
        value *= modifier;
      }
      cursor = cursor.parentNodeId == null
          ? null
          : _nodes[cursor.parentNodeId!];
    }
    return value;
  }

  void tryFire(List<EnemyComponent> enemies, TargetingSystem targetingSystem) {
    if (_cooldown > 0) {
      return;
    }

    final target = targetingSystem.findTarget(
      towerPosition: position,
      rangeInTiles: range,
      tileSize: tileSize,
      enemies: enemies,
      strategy: targetingStrategy,
    );

    if (target == null) {
      _lastTarget = null;
      _rampMultiplier = 1;
      return;
    }

    if (_lastTarget == target) {
      _rampMultiplier = min(2, _rampMultiplier + 0.1);
    } else {
      _rampMultiplier = 1;
    }

    _lastTarget = target;
    final projectile = _createProjectile(target, enemies);
    onFire(projectile);
    _cooldown = 1 / max(0.1, fireRate);
  }

  ProjectileComponent _createProjectile(
    EnemyComponent target,
    List<EnemyComponent> enemies,
  ) {
    final mechanic = specialMechanic ?? '';
    var behavior = ProjectileBehavior.direct;
    var splashRadius = definition.baseStats['splashRadius'] ?? 0;
    var pierce = 0;
    var chain = 0;
    var dot = false;
    var dotDps = definition.baseStats['dotDamage'] ?? 0;
    var dotDuration = 2.5;
    var finalDamage = damage;

    if (definition.projectileFamily == ProjectileFamily.rocket ||
        mechanic.contains('cluster') ||
        mechanic.contains('siege')) {
      behavior = ProjectileBehavior.splash;
      splashRadius = max(
        splashRadius,
        mechanic.contains('cluster') ? 1.2 : 0.8,
      );
    }

    if (mechanic.contains('piercing')) {
      behavior = ProjectileBehavior.piercing;
      pierce = mechanic.contains('mastery') ? 3 : 2;
    }

    if (mechanic.contains('chain_lightning')) {
      behavior = ProjectileBehavior.chain;
      chain = mechanic.contains('mastery') ? 3 : 2;
      finalDamage *= 0.9;
    }

    if (mechanic.contains('beam_ramp')) {
      finalDamage *= _rampMultiplier;
    }

    if (mechanic.contains('corrosion') || definition.id.contains('spitter')) {
      dot = true;
      dotDps = max(dotDps, mechanic.contains('mastery') ? 5 : 3);
      dotDuration = mechanic.contains('mastery') ? 4 : 3;
    }

    if (mechanic.contains('execute_crit')) {
      if (target.currentHp <= target.definition.hp * 0.5) {
        finalDamage *= 2;
      }
    }

    if (definition.projectileFamily == ProjectileFamily.bioUnit) {
      behavior = ProjectileBehavior.summon;
      finalDamage *= mechanic.contains('alpha') ? 2.2 : 1.3;
    }

    final damageType = switch (definition.faction) {
      Faction.terran => 'physical',
      Faction.synthari => 'energy',
      Faction.xenos => 'biological',
    };

    return ProjectileComponent(
      target: target,
      damage: finalDamage,
      speed: projectileSpeed,
      start: position,
      spriteAssetPath: projectileSpriteAssetPath,
      enemyProvider: () => enemies,
      behavior: behavior,
      splashRadius: splashRadius,
      remainingPierces: pierce,
      chainCount: chain,
      appliesDot: dot,
      dotDps: dotDps,
      dotDuration: dotDuration,
      damageType: damageType,
    );
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (_cooldown > 0) {
      _cooldown -= dt;
    }
  }

  @override
  void render(Canvas canvas) {
    final sprite = _sprite;
    if (sprite != null) {
      final size = Vector2.all(radius * 2.3);
      sprite.render(
        canvas,
        position: Vector2(-size.x / 2, -size.y / 2),
        size: size,
      );
      return;
    }
    super.render(canvas);
  }

  static Color _colorFromHex(String value) {
    final normalized = value.replaceFirst('#', '');
    final hex = normalized.length == 6 ? 'FF$normalized' : normalized;
    return Color(int.parse(hex, radix: 16));
  }
}
