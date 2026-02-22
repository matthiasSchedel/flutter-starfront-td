import 'package:flame/components.dart';

import '../components/enemy_component.dart';

enum TargetingStrategy { nearest, strongest, weakest, first, last }

class TargetingSystem {
  const TargetingSystem();

  EnemyComponent? findTarget({
    required Vector2 towerPosition,
    required double rangeInTiles,
    required double tileSize,
    required List<EnemyComponent> enemies,
    required TargetingStrategy strategy,
  }) {
    final inRange = enemies
        .where((enemy) {
          if (!enemy.isAlive || enemy.isRemoved) {
            return false;
          }
          return enemy.position.distanceTo(towerPosition) <=
              (rangeInTiles * tileSize);
        })
        .toList(growable: false);

    if (inRange.isEmpty) {
      return null;
    }

    EnemyComponent selected = inRange.first;
    switch (strategy) {
      case TargetingStrategy.nearest:
        var bestDistance = double.infinity;
        for (final enemy in inRange) {
          final distance = enemy.position.distanceTo(towerPosition);
          if (distance < bestDistance) {
            selected = enemy;
            bestDistance = distance;
          }
        }
      case TargetingStrategy.strongest:
        var hp = -1.0;
        for (final enemy in inRange) {
          if (enemy.currentHp > hp) {
            hp = enemy.currentHp;
            selected = enemy;
          }
        }
      case TargetingStrategy.weakest:
        var hp = double.infinity;
        for (final enemy in inRange) {
          if (enemy.currentHp < hp) {
            hp = enemy.currentHp;
            selected = enemy;
          }
        }
      case TargetingStrategy.first:
        var progress = -1.0;
        for (final enemy in inRange) {
          if (enemy.pathProgress > progress) {
            progress = enemy.pathProgress;
            selected = enemy;
          }
        }
      case TargetingStrategy.last:
        var progress = double.infinity;
        for (final enemy in inRange) {
          if (enemy.pathProgress < progress) {
            progress = enemy.pathProgress;
            selected = enemy;
          }
        }
    }

    return selected;
  }
}
