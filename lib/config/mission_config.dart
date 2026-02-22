import '../models/faction.dart';
import '../models/enemy.dart';
import '../models/mission.dart';
import '../models/wave.dart';

class MissionConfig {
  const MissionConfig._();

  static Mission get phaseOneMission => Mission(
    id: 'terran_01',
    name: 'Breachpoint',
    briefingText:
        'Command, hold the line at Breachpoint. Enemy scouts are probing our defenses.',
    playerFaction: Faction.terran,
    enemyFaction: Faction.xenos,
    gridCols: 15,
    gridRows: 9,
    paths: const [
      [
        GridCoord(col: 0, row: 4),
        GridCoord(col: 3, row: 4),
        GridCoord(col: 3, row: 2),
        GridCoord(col: 8, row: 2),
        GridCoord(col: 8, row: 6),
        GridCoord(col: 14, row: 6),
      ],
    ],
    buildableZones: const [
      [
        GridCoord(col: 2, row: 3),
        GridCoord(col: 2, row: 5),
        GridCoord(col: 5, row: 1),
        GridCoord(col: 5, row: 3),
        GridCoord(col: 6, row: 6),
        GridCoord(col: 9, row: 4),
        GridCoord(col: 10, row: 7),
        GridCoord(col: 12, row: 4),
      ],
    ],
    waves: const [
      Wave(
        waveNumber: 1,
        groups: [
          WaveGroup(
            type: EnemyType.grunt,
            count: 8,
            spawnInterval: 0.8,
            pathIndex: 0,
          ),
        ],
        timeBetweenGroups: 1,
        baseReward: 35,
      ),
      Wave(
        waveNumber: 2,
        groups: [
          WaveGroup(
            type: EnemyType.grunt,
            count: 10,
            spawnInterval: 0.7,
            pathIndex: 0,
          ),
          WaveGroup(
            type: EnemyType.runner,
            count: 4,
            spawnInterval: 0.5,
            pathIndex: 0,
          ),
        ],
        timeBetweenGroups: 2,
        baseReward: 45,
      ),
      Wave(
        waveNumber: 3,
        groups: [
          WaveGroup(
            type: EnemyType.tank,
            count: 2,
            spawnInterval: 2.2,
            pathIndex: 0,
          ),
          WaveGroup(
            type: EnemyType.grunt,
            count: 8,
            spawnInterval: 0.6,
            pathIndex: 0,
          ),
        ],
        timeBetweenGroups: 2,
        baseReward: 70,
      ),
    ],
    startingGold: 200,
    startingLives: 20,
    difficulties: const {
      Difficulty.normal: DifficultyModifier(
        enemyHpMultiplier: 1,
        enemySpeedMultiplier: 1,
        goldMultiplier: 1,
        techPointMultiplier: 1,
      ),
      Difficulty.hard: DifficultyModifier(
        enemyHpMultiplier: 1.4,
        enemySpeedMultiplier: 1.1,
        goldMultiplier: 0.9,
        techPointMultiplier: 1.5,
      ),
      Difficulty.nightmare: DifficultyModifier(
        enemyHpMultiplier: 2,
        enemySpeedMultiplier: 1.2,
        goldMultiplier: 0.8,
        techPointMultiplier: 2,
      ),
    },
  );
}
