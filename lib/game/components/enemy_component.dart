import 'dart:math';

import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import '../../models/enemy.dart';

class EnemyComponent extends CircleComponent {
  EnemyComponent({
    required this.definition,
    required this.path,
    required this.onReachEnd,
    required this.onDeath,
    required double radius,
  }) : currentHp = definition.hp,
       super(radius: radius, paint: Paint()..color = const Color(0xFFD64545));

  final EnemyDefinition definition;
  final List<Vector2> path;
  final VoidCallback onReachEnd;
  final VoidCallback onDeath;

  int _targetPathIndex = 1;
  double currentHp;
  bool isAlive = true;
  double pathProgress = 0;

  double get speed => definition.speed;
  double get armor => definition.armor;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    anchor = Anchor.center;
    if (path.isNotEmpty) {
      position = path.first.clone();
    }
  }

  void applyDamage(double damage) {
    if (!isAlive) {
      return;
    }
    final mitigated = max(1, damage - armor);
    currentHp -= mitigated;
    if (currentHp <= 0) {
      isAlive = false;
      onDeath();
      removeFromParent();
    }
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (!isAlive || path.length < 2 || _targetPathIndex >= path.length) {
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
