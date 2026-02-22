import 'package:flutter/material.dart';

import '../models/faction.dart';
import '../models/tower.dart';
import '../models/upgrade_node.dart';

class FactionConfig {
  const FactionConfig._();

  static const terranColor = Color(0xFF4682B4);
  static const synthariColor = Color(0xFF9B59B6);
  static const xenosColor = Color(0xFF2ECC71);

  static final Map<Faction, List<TowerDefinition>> towersByFaction = {
    Faction.terran: [
      _createTower(
        id: 'terran_gatling',
        faction: Faction.terran,
        name: 'Gatling Turret',
        archetype: TowerArchetype.fastSingleTarget,
        baseCost: 60,
        color: '#4682B4',
        baseStats: {
          'damage': 8,
          'range': 2.8,
          'fireRate': 4.0,
          'projectileSpeed': 8.0,
        },
        branchA: 'railgun',
        branchB: 'minigun',
      ),
      _createTower(
        id: 'terran_rocket',
        faction: Faction.terran,
        name: 'Rocket Battery',
        archetype: TowerArchetype.slowAoe,
        baseCost: 80,
        color: '#5A8DC1',
        baseStats: {
          'damage': 32,
          'range': 3.4,
          'fireRate': 0.7,
          'splashRadius': 0.6,
        },
        branchA: 'cluster_missiles',
        branchB: 'siege_cannon',
      ),
    ],
    Faction.synthari: [
      _createTower(
        id: 'synthari_pulse',
        faction: Faction.synthari,
        name: 'Pulse Spire',
        archetype: TowerArchetype.fastSingleTarget,
        baseCost: 65,
        color: '#9B59B6',
        baseStats: {
          'damage': 10,
          'range': 3.0,
          'fireRate': 3.2,
          'projectileSpeed': 9.0,
        },
        branchA: 'disruption_beam',
        branchB: 'arc_pylon',
      ),
      _createTower(
        id: 'synthari_obelisk',
        faction: Faction.synthari,
        name: 'Phase Obelisk',
        archetype: TowerArchetype.slowAoe,
        baseCost: 85,
        color: '#AA6AC7',
        baseStats: {
          'damage': 22,
          'range': 2.4,
          'fireRate': 0.8,
          'splashRadius': 1.0,
        },
        branchA: 'void_rift',
        branchB: 'shield_pylon',
      ),
    ],
    Faction.xenos: [
      _createTower(
        id: 'xenos_spitter',
        faction: Faction.xenos,
        name: 'Spitter Nest',
        archetype: TowerArchetype.fastSingleTarget,
        baseCost: 55,
        color: '#2ECC71',
        baseStats: {
          'damage': 7,
          'range': 2.9,
          'fireRate': 3.8,
          'dotDamage': 2.5,
        },
        branchA: 'corrosion_hive',
        branchB: 'barb_launcher',
      ),
      _createTower(
        id: 'xenos_spawner',
        faction: Faction.xenos,
        name: 'Spawner Den',
        archetype: TowerArchetype.summon,
        baseCost: 75,
        color: '#30D47A',
        baseStats: {
          'damage': 18,
          'range': 2.0,
          'fireRate': 0.9,
          'spawnCount': 1,
        },
        branchA: 'swarm_pit',
        branchB: 'alpha_den',
      ),
    ],
  };

  static TowerDefinition _createTower({
    required String id,
    required Faction faction,
    required String name,
    required TowerArchetype archetype,
    required int baseCost,
    required String color,
    required Map<String, double> baseStats,
    required String branchA,
    required String branchB,
  }) {
    final tier1 = UpgradeNode(
      id: '${id}_t1',
      name: '$name Mk.II',
      description: 'Core stat boost',
      tier: 1,
      goldCost: (baseCost * 1.5).round(),
      statModifiers: const {'damage': 1.2, 'range': 1.1, 'fireRate': 1.1},
      childNodeIds: ['${id}_${branchA}_t2', '${id}_${branchB}_t2'],
      parentNodeId: '${id}_base',
      spriteKey: '${id}_t1',
    );

    return TowerDefinition(
      id: id,
      faction: faction,
      name: name,
      archetype: archetype,
      baseCost: baseCost,
      baseStats: baseStats,
      placeholderColor: color,
      upgradeRoot: UpgradeNode(
        id: '${id}_base',
        name: '$name Base',
        description: 'Base tower',
        tier: 0,
        goldCost: baseCost,
        statModifiers: const {},
        childNodeIds: [tier1.id],
        spriteKey: '${id}_base',
      ),
    );
  }
}
