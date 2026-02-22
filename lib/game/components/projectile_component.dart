import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import 'enemy_component.dart';

class ProjectileComponent extends CircleComponent {
  ProjectileComponent({
    required this.target,
    required this.damage,
    required this.speed,
    required Vector2 start,
    this.splashRadius = 0,
  }) : super(
         radius: 4,
         paint: Paint()..color = const Color(0xFFFACC15),
         position: start.clone(),
         anchor: Anchor.center,
       );

  final EnemyComponent target;
  final double damage;
  final double speed;
  final double splashRadius;

  @override
  void update(double dt) {
    super.update(dt);
    if (!target.isAlive || target.isRemoved) {
      removeFromParent();
      return;
    }

    final toTarget = target.position - position;
    final distance = toTarget.length;
    if (distance <= 1) {
      target.applyDamage(damage);
      removeFromParent();
      return;
    }

    final direction = toTarget / distance;
    position += direction * speed * 60 * dt;
  }
}
