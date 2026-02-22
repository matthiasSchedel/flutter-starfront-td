import 'package:flame/components.dart';

import '../../models/mission.dart';
import '../../models/tower.dart';
import '../components/enemy_component.dart';
import '../components/projectile_component.dart';
import '../components/tower_component.dart';
import '../systems/economy_system.dart';
import '../systems/targeting_system.dart';

class TowerManager {
  TowerManager({required this.economySystem});

  final EconomySystem economySystem;
  final List<TowerComponent> towers = <TowerComponent>[];

  bool isOccupied(GridCoord coord, List<GridCoord> occupiedCoords) {
    return occupiedCoords.any(
      (cell) => cell.col == coord.col && cell.row == coord.row,
    );
  }

  bool placeTower({
    required TowerDefinition definition,
    required Vector2 position,
    required Component parent,
    required List<GridCoord> occupiedCoords,
    required GridCoord gridCoord,
    required void Function(ProjectileComponent projectile) onFire,
  }) {
    if (!economySystem.deductGold(definition.baseCost)) {
      return false;
    }

    final tower = TowerComponent(
      definition: definition,
      center: position,
      onFire: onFire,
      targetingStrategy: TargetingStrategy.nearest,
      tier: 0,
    );
    towers.add(tower);
    occupiedCoords.add(gridCoord);
    parent.add(tower);
    return true;
  }

  void tickTowers({
    required List<EnemyComponent> enemies,
    required TargetingSystem targetingSystem,
  }) {
    for (final tower in towers) {
      tower.tryFire(enemies, targetingSystem);
    }
  }
}
