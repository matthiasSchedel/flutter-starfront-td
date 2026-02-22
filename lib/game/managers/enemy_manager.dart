import 'package:flame/components.dart';

import '../components/enemy_component.dart';

class EnemyManager {
  final List<EnemyComponent> enemies = <EnemyComponent>[];

  void add(EnemyComponent enemy, Component parent) {
    enemies.add(enemy);
    parent.add(enemy);
  }

  void cleanup() {
    enemies.removeWhere((enemy) => !enemy.isAlive || enemy.isRemoved);
  }

  bool get hasAliveEnemies =>
      enemies.any((enemy) => enemy.isAlive && !enemy.isRemoved);
}
