import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import '../../models/tower.dart';
import '../systems/targeting_system.dart';
import 'enemy_component.dart';
import 'projectile_component.dart';

class TowerComponent extends CircleComponent {
  TowerComponent({
    required this.definition,
    required Vector2 center,
    required this.onFire,
    required this.targetingStrategy,
    required this.tier,
  }) : super(
         radius: 14,
         paint: Paint()..color = const Color(0xFF4682B4),
         position: center,
         anchor: Anchor.center,
       );

  final TowerDefinition definition;
  final int tier;
  final TargetingStrategy targetingStrategy;
  final void Function(ProjectileComponent projectile) onFire;

  double _cooldown = 0;

  double get range => definition.baseStats['range'] ?? 2.8;

  double get damage {
    final base = definition.baseStats['damage'] ?? 6;
    return base * (1 + (tier * 0.2));
  }

  double get fireRate => definition.baseStats['fireRate'] ?? 1;

  double get projectileSpeed => definition.baseStats['projectileSpeed'] ?? 8;

  void tryFire(List<EnemyComponent> enemies, TargetingSystem targetingSystem) {
    if (_cooldown > 0) {
      return;
    }

    final target = targetingSystem.findTarget(
      towerPosition: position,
      rangeInTiles: range,
      enemies: enemies,
      strategy: targetingStrategy,
    );

    if (target == null) {
      return;
    }

    final projectile = ProjectileComponent(
      target: target,
      damage: damage,
      speed: projectileSpeed,
      start: position,
      splashRadius: definition.baseStats['splashRadius'] ?? 0,
    );
    onFire(projectile);
    _cooldown = 1 / fireRate;
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (_cooldown > 0) {
      _cooldown -= dt;
    }
  }
}
