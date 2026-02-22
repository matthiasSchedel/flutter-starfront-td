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
          'fireRate': 4,
          'projectileSpeed': 8,
        },
        branchA: 'railgun',
        branchASpecial: 'piercing',
        branchB: 'minigun',
        branchBSpecial: 'spin_up',
        projectileFamily: ProjectileFamily.bullet,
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
          'splashRadius': 0.8,
          'projectileSpeed': 5,
        },
        branchA: 'cluster_missiles',
        branchASpecial: 'cluster',
        branchB: 'siege_cannon',
        branchBSpecial: 'siege',
        projectileFamily: ProjectileFamily.rocket,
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
          'range': 3,
          'fireRate': 3.2,
          'projectileSpeed': 8,
        },
        branchA: 'disruption_beam',
        branchASpecial: 'beam_ramp',
        branchB: 'arc_pylon',
        branchBSpecial: 'chain_lightning',
        projectileFamily: ProjectileFamily.beam,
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
          'splashRadius': 1.1,
        },
        branchA: 'void_rift',
        branchASpecial: 'dot_zone',
        branchB: 'shield_pylon',
        branchBSpecial: 'aura_shield',
        projectileFamily: ProjectileFamily.aoePulse,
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
          'projectileSpeed': 9,
          'dotDamage': 2.5,
        },
        branchA: 'corrosion_hive',
        branchASpecial: 'corrosion_pool',
        branchB: 'barb_launcher',
        branchBSpecial: 'execute_crit',
        projectileFamily: ProjectileFamily.bullet,
      ),
      _createTower(
        id: 'xenos_spawner',
        faction: Faction.xenos,
        name: 'Spawner Den',
        archetype: TowerArchetype.summon,
        baseCost: 75,
        color: '#30D47A',
        baseStats: {'damage': 16, 'range': 2, 'fireRate': 0.9, 'spawnCount': 1},
        branchA: 'swarm_pit',
        branchASpecial: 'swarm_spawn',
        branchB: 'alpha_den',
        branchBSpecial: 'alpha_spawn',
        projectileFamily: ProjectileFamily.bioUnit,
      ),
    ],
  };

  static TowerDefinition towerById(String id) {
    for (final factionTowers in towersByFaction.values) {
      for (final tower in factionTowers) {
        if (tower.id == id) {
          return tower;
        }
      }
    }

    throw StateError('Unknown tower id: $id');
  }

  static TowerDefinition _createTower({
    required String id,
    required Faction faction,
    required String name,
    required TowerArchetype archetype,
    required int baseCost,
    required String color,
    required Map<String, double> baseStats,
    required String branchA,
    required String branchASpecial,
    required String branchB,
    required String branchBSpecial,
    required ProjectileFamily projectileFamily,
  }) {
    final root = UpgradeNode(
      id: '${id}_base',
      name: '$name Base',
      description: 'Base tower',
      tier: 0,
      goldCost: baseCost,
      childNodeIds: ['${id}_t1'],
      spriteKey: '${id}_base',
    );

    final tier1 = UpgradeNode(
      id: '${id}_t1',
      name: '$name Mk.II',
      description: 'Core stat boost',
      tier: 1,
      goldCost: (baseCost * 1.5).round(),
      statModifiers: const {'damage': 1.2, 'range': 1.1, 'fireRate': 1.1},
      childNodeIds: ['${id}_${branchA}_t2', '${id}_${branchB}_t2'],
      parentNodeId: root.id,
      spriteKey: '${id}_t1',
    );

    final branchATier2 = UpgradeNode(
      id: '${id}_${branchA}_t2',
      name: _titleCase(branchA),
      description: 'Branch A specialization',
      tier: 2,
      goldCost: (baseCost * 2).round(),
      statModifiers: const {'damage': 1.2, 'range': 1.1},
      specialMechanic: branchASpecial,
      childNodeIds: ['${id}_${branchA}_t3'],
      parentNodeId: tier1.id,
      spriteKey: '${id}_${branchA}_t2',
    );

    final branchATier3 = UpgradeNode(
      id: '${id}_${branchA}_t3',
      name: '${_titleCase(branchA)} Mastery',
      description: 'Branch A mastery',
      tier: 3,
      goldCost: (baseCost * 3).round(),
      statModifiers: const {'damage': 1.25, 'fireRate': 1.15},
      specialMechanic: '${branchASpecial}_mastery',
      parentNodeId: branchATier2.id,
      spriteKey: '${id}_${branchA}_t3',
    );

    final branchBTier2 = UpgradeNode(
      id: '${id}_${branchB}_t2',
      name: _titleCase(branchB),
      description: 'Branch B specialization',
      tier: 2,
      goldCost: (baseCost * 2).round(),
      statModifiers: const {'damage': 1.15, 'fireRate': 1.2},
      specialMechanic: branchBSpecial,
      childNodeIds: ['${id}_${branchB}_t3'],
      parentNodeId: tier1.id,
      spriteKey: '${id}_${branchB}_t2',
    );

    final branchBTier3 = UpgradeNode(
      id: '${id}_${branchB}_t3',
      name: '${_titleCase(branchB)} Mastery',
      description: 'Branch B mastery',
      tier: 3,
      goldCost: (baseCost * 3).round(),
      statModifiers: const {'damage': 1.2, 'range': 1.1, 'fireRate': 1.2},
      specialMechanic: '${branchBSpecial}_mastery',
      parentNodeId: branchBTier2.id,
      spriteKey: '${id}_${branchB}_t3',
    );

    return TowerDefinition(
      id: id,
      faction: faction,
      name: name,
      archetype: archetype,
      baseCost: baseCost,
      baseStats: baseStats,
      upgradeRoot: root,
      upgradeNodes: [
        root,
        tier1,
        branchATier2,
        branchATier3,
        branchBTier2,
        branchBTier3,
      ],
      placeholderColor: color,
      projectileFamily: projectileFamily,
    );
  }

  static String _titleCase(String raw) {
    return raw
        .split('_')
        .map((chunk) => '${chunk[0].toUpperCase()}${chunk.substring(1)}')
        .join(' ');
  }
}
