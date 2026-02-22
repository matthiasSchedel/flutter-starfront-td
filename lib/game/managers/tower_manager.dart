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
  final Map<GridCoord, TowerComponent> _towerByCell =
      <GridCoord, TowerComponent>{};

  TowerComponent? towerAt(GridCoord coord) => _towerByCell[coord];

  bool isOccupied(GridCoord coord) => _towerByCell.containsKey(coord);

  bool placeTower({
    required TowerDefinition definition,
    required Vector2 position,
    required Component parent,
    required GridCoord gridCoord,
    required double tileSize,
    required String? spriteAssetPath,
    required String? projectileSpriteAssetPath,
    required void Function(ProjectileComponent projectile) onFire,
  }) {
    if (!economySystem.deductGold(definition.baseCost)) {
      return false;
    }

    final tower = TowerComponent(
      definition: definition,
      gridCoord: gridCoord,
      center: position,
      tileSize: tileSize,
      spriteAssetPath: spriteAssetPath,
      projectileSpriteAssetPath: projectileSpriteAssetPath,
      onFire: onFire,
      targetingStrategy: TargetingStrategy.nearest,
    );
    towers.add(tower);
    _towerByCell[gridCoord] = tower;
    tower.investedGold = definition.baseCost;
    parent.add(tower);
    return true;
  }

  bool upgradeTower(TowerComponent tower, String nodeId) {
    final node = tower.availableUpgrades
        .where((n) => n.id == nodeId)
        .firstOrNull;
    if (node == null) {
      return false;
    }

    if (!economySystem.deductGold(node.goldCost)) {
      return false;
    }

    final upgraded = tower.upgrade(nodeId);
    if (upgraded) {
      tower.investedGold += node.goldCost;
    }
    return upgraded;
  }

  int? sellTower(TowerComponent tower) {
    final existing = _towerByCell[tower.gridCoord];
    if (existing == null) {
      return null;
    }

    towers.remove(existing);
    _towerByCell.remove(tower.gridCoord);
    existing.removeFromParent();
    return economySystem.sellRefund(existing.totalInvestedGold);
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

extension<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
