import 'dart:math';

import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import '../../models/enemy.dart';

typedef EnemyDamageCallback = void Function(double amount, Vector2 position);

class EnemyComponent extends CircleComponent {
  EnemyComponent({
    required this.definition,
    required this.path,
    required this.spriteAssetPath,
    required this.onReachEnd,
    required this.onDeath,
    required this.enemyProvider,
    required double radius,
    this.onDamage,
  }) : currentHp = definition.hp,
       _shieldRemaining = definition.shield,
       super(radius: radius, paint: Paint()..color = const Color(0xFFD64545));

  final EnemyDefinition definition;
  final List<Vector2> path;
  final String? spriteAssetPath;
  final VoidCallback onReachEnd;
  final VoidCallback onDeath;
  final List<EnemyComponent> Function() enemyProvider;
  final EnemyDamageCallback? onDamage;
  Sprite? _sprite;

  int _targetPathIndex = 1;
  double currentHp;
  bool isAlive = true;
  double pathProgress = 0;

  double _dotDps = 0;
  double _dotRemaining = 0;
  double _slowMultiplier = 1;
  double _slowRemaining = 0;
  double _stunRemaining = 0;
  double _shieldRemaining;
  double _healTick = 1;

  double get speed => definition.speed * _slowMultiplier;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    anchor = Anchor.center;
    if (path.isNotEmpty) {
      position = path.first.clone();
    }
    final assetPath = spriteAssetPath;
    if (assetPath == null) {
      return;
    }
    try {
      _sprite = await Sprite.load(assetPath);
    } catch (_) {
      _sprite = null;
    }
  }

  void applyDamage(double damage, {String damageType = 'physical'}) {
    if (!isAlive) {
      return;
    }

    var modified = damage;
    if (_shieldRemaining > 0) {
      final absorbed = min(_shieldRemaining, modified);
      _shieldRemaining -= absorbed;
      modified -= absorbed;
      if (modified <= 0) {
        return;
      }
    }

    modified *= _resistanceFactor(damageType);
    modified = max(1, modified - definition.armor);

    currentHp -= modified;
    onDamage?.call(modified, position.clone());
    if (currentHp <= 0) {
      _kill();
    }
  }

  double _resistanceFactor(String damageType) {
    return switch (definition.resistanceType) {
      ResistanceType.physical when damageType == 'physical' => 0.8,
      ResistanceType.energy when damageType == 'energy' => 0.8,
      ResistanceType.biological when damageType == 'biological' => 0.8,
      _ => 1,
    };
  }

  void applyDot({required double dps, required double duration}) {
    _dotDps = max(_dotDps, dps);
    _dotRemaining = max(_dotRemaining, duration);
  }

  void applySlow({required double multiplier, required double duration}) {
    _slowMultiplier = min(_slowMultiplier, multiplier);
    _slowRemaining = max(_slowRemaining, duration);
  }

  void applyStun(double duration) {
    _stunRemaining = max(_stunRemaining, duration);
  }

  void _healNearbyAllies(double amount) {
    final allies = enemyProvider();
    for (final ally in allies) {
      if (!ally.isAlive || ally.isRemoved || ally == this) {
        continue;
      }
      final inRange = ally.position.distanceTo(position) <= 80;
      if (inRange) {
        ally.currentHp = min(ally.definition.hp, ally.currentHp + amount);
      }
    }
  }

  void _kill() {
    if (!isAlive) {
      return;
    }
    isAlive = false;
    onDeath();
    removeFromParent();
  }

  @override
  void render(Canvas canvas) {
    final sprite = _sprite;
    if (sprite != null) {
      final size = Vector2.all(radius * 2.4);
      sprite.render(
        canvas,
        position: Vector2(-size.x / 2, -size.y / 2),
        size: size,
      );
      return;
    }
    super.render(canvas);
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (!isAlive) {
      return;
    }

    if (_dotRemaining > 0) {
      _dotRemaining -= dt;
      applyDamage(_dotDps * dt, damageType: 'biological');
    }

    if (definition.healingPerSecond > 0) {
      _healTick -= dt;
      if (_healTick <= 0) {
        _healNearbyAllies(definition.healingPerSecond);
        _healTick = 1;
      }
    }

    if (_slowRemaining > 0) {
      _slowRemaining -= dt;
      if (_slowRemaining <= 0) {
        _slowMultiplier = 1;
      }
    }

    if (_stunRemaining > 0) {
      _stunRemaining -= dt;
      return;
    }

    if (path.length < 2 || _targetPathIndex >= path.length) {
      return;
    }

    final target = path[_targetPathIndex];
    final toTarget = target - position;
    final distance = toTarget.length;
    if (distance <= 0.001) {
      _targetPathIndex += 1;
      if (_targetPathIndex >= path.length) {
        isAlive = false;
        onReachEnd();
        removeFromParent();
      }
      return;
    }

    final move = speed * 40 * dt;
    final direction = toTarget / distance;
    if (move >= distance) {
      position = target.clone();
      _targetPathIndex += 1;
      pathProgress = _targetPathIndex / (path.length - 1);
      if (_targetPathIndex >= path.length) {
        isAlive = false;
        onReachEnd();
        removeFromParent();
      }
      return;
    }

    position += direction * move;
    pathProgress = _targetPathIndex / (path.length - 1);
  }
}
