import 'dart:math';

import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import 'enemy_component.dart';

enum ProjectileBehavior { direct, piercing, splash, chain, summon }

class ProjectileComponent extends CircleComponent {
  ProjectileComponent({
    required this.target,
    required this.damage,
    required this.speed,
    required Vector2 start,
    this.spriteAssetPath,
    required this.enemyProvider,
    required this.behavior,
    this.splashRadius = 0,
    this.remainingPierces = 0,
    this.chainCount = 0,
    this.appliesDot = false,
    this.dotDps = 0,
    this.dotDuration = 0,
    this.damageType = 'physical',
  }) : super(
         radius: 4,
         paint: Paint()..color = const Color(0xFFFACC15),
         position: start.clone(),
         anchor: Anchor.center,
       );

  final EnemyComponent target;
  final double damage;
  final double speed;
  final String? spriteAssetPath;
  final double splashRadius;
  final int remainingPierces;
  final int chainCount;
  final bool appliesDot;
  final double dotDps;
  final double dotDuration;
  final String damageType;
  final ProjectileBehavior behavior;
  final List<EnemyComponent> Function() enemyProvider;
  Sprite? _sprite;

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
      _hitTarget(target);
      return;
    }

    final direction = toTarget / distance;
    position += direction * speed * 60 * dt;
  }

  void _hitTarget(EnemyComponent primary) {
    switch (behavior) {
      case ProjectileBehavior.direct:
        _applyDirect(primary, damage);
      case ProjectileBehavior.piercing:
        _applyDirect(primary, damage);
        _applyPiercing(primary);
      case ProjectileBehavior.splash:
        _applySplash(primary);
      case ProjectileBehavior.chain:
        _applyDirect(primary, damage);
        _applyChain(primary);
      case ProjectileBehavior.summon:
        _applyDirect(primary, damage);
    }
    removeFromParent();
  }

  void _applyDirect(EnemyComponent enemy, double amount) {
    enemy.applyDamage(amount, damageType: damageType);
    if (appliesDot) {
      enemy.applyDot(dps: dotDps, duration: dotDuration);
    }
  }

  void _applySplash(EnemyComponent centerTarget) {
    final enemies = enemyProvider();
    for (final enemy in enemies) {
      if (!enemy.isAlive || enemy.isRemoved) {
        continue;
      }
      final distance = enemy.position.distanceTo(centerTarget.position);
      if (distance <= splashRadius * 32) {
        final falloff = max(0.4, 1 - (distance / (splashRadius * 32)));
        _applyDirect(enemy, damage * falloff);
      }
    }
  }

  void _applyPiercing(EnemyComponent centerTarget) {
    if (remainingPierces <= 0) {
      return;
    }
    final enemies = enemyProvider();
    final others =
        enemies
            .where(
              (enemy) =>
                  enemy != centerTarget && enemy.isAlive && !enemy.isRemoved,
            )
            .toList(growable: false)
          ..sort(
            (a, b) => a.position
                .distanceTo(centerTarget.position)
                .compareTo(b.position.distanceTo(centerTarget.position)),
          );

    for (final enemy in others.take(remainingPierces)) {
      _applyDirect(enemy, damage * 0.8);
    }
  }

  void _applyChain(EnemyComponent centerTarget) {
    if (chainCount <= 0) {
      return;
    }
    final enemies = enemyProvider();
    final others =
        enemies
            .where(
              (enemy) =>
                  enemy != centerTarget && enemy.isAlive && !enemy.isRemoved,
            )
            .toList(growable: false)
          ..sort(
            (a, b) => a.position
                .distanceTo(centerTarget.position)
                .compareTo(b.position.distanceTo(centerTarget.position)),
          );

    var multiplier = 0.7;
    for (final enemy in others.take(chainCount)) {
      _applyDirect(enemy, damage * multiplier);
      multiplier *= 0.75;
    }
  }

  @override
  void render(Canvas canvas) {
    final sprite = _sprite;
    if (sprite != null) {
      final size = Vector2.all(radius * 3);
      sprite.render(
        canvas,
        position: Vector2(-size.x / 2, -size.y / 2),
        size: size,
      );
      return;
    }
    super.render(canvas);
  }
}
