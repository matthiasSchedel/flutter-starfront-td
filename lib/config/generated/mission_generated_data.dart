import '../../models/faction.dart';
import '../../models/enemy.dart';
import '../../models/mission.dart';
import '../../models/wave.dart';

class MissionGeneratedData {
  const MissionGeneratedData._();

  static const List<Mission> all = [
    Mission(
      id: 'terran_01',
      name: 'Terran Mission 1',
      briefingText: 'Terran command report: hold sector 1 and repel Xenos incursions.',
      playerFaction: Faction.terran,
      enemyFaction: Faction.xenos,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 3),
          GridCoord(col: 8, row: 3),
          GridCoord(col: 8, row: 5),
          GridCoord(col: 14, row: 5),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 1, row: 2),
          GridCoord(col: 1, row: 6),
          GridCoord(col: 3, row: 1),
          GridCoord(col: 3, row: 7),
          GridCoord(col: 5, row: 2),
          GridCoord(col: 5, row: 6),
          GridCoord(col: 8, row: 1),
          GridCoord(col: 8, row: 7),
          GridCoord(col: 10, row: 2),
          GridCoord(col: 10, row: 6),
          GridCoord(col: 12, row: 3),
          GridCoord(col: 12, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 205,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
    Mission(
      id: 'terran_02',
      name: 'Terran Mission 2',
      briefingText: 'Terran command report: hold sector 2 and repel Synthari incursions.',
      playerFaction: Faction.terran,
      enemyFaction: Faction.synthari,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 8, row: 4),
          GridCoord(col: 8, row: 6),
          GridCoord(col: 14, row: 6),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 2, row: 2),
          GridCoord(col: 2, row: 6),
          GridCoord(col: 4, row: 1),
          GridCoord(col: 4, row: 7),
          GridCoord(col: 6, row: 2),
          GridCoord(col: 6, row: 6),
          GridCoord(col: 9, row: 1),
          GridCoord(col: 9, row: 7),
          GridCoord(col: 11, row: 2),
          GridCoord(col: 11, row: 6),
          GridCoord(col: 13, row: 3),
          GridCoord(col: 13, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 210,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
    Mission(
      id: 'terran_03',
      name: 'Terran Mission 3',
      briefingText: 'Terran command report: hold sector 3 and repel Xenos incursions.',
      playerFaction: Faction.terran,
      enemyFaction: Faction.xenos,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 2),
          GridCoord(col: 8, row: 2),
          GridCoord(col: 8, row: 5),
          GridCoord(col: 14, row: 5),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 1, row: 2),
          GridCoord(col: 1, row: 6),
          GridCoord(col: 3, row: 1),
          GridCoord(col: 3, row: 7),
          GridCoord(col: 5, row: 2),
          GridCoord(col: 5, row: 6),
          GridCoord(col: 8, row: 1),
          GridCoord(col: 8, row: 7),
          GridCoord(col: 10, row: 2),
          GridCoord(col: 10, row: 6),
          GridCoord(col: 12, row: 3),
          GridCoord(col: 12, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 215,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
    Mission(
      id: 'terran_04',
      name: 'Terran Mission 4',
      briefingText: 'Terran command report: hold sector 4 and repel Synthari incursions.',
      playerFaction: Faction.terran,
      enemyFaction: Faction.synthari,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 3),
          GridCoord(col: 8, row: 3),
          GridCoord(col: 8, row: 6),
          GridCoord(col: 14, row: 6),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 2, row: 2),
          GridCoord(col: 2, row: 6),
          GridCoord(col: 4, row: 1),
          GridCoord(col: 4, row: 7),
          GridCoord(col: 6, row: 2),
          GridCoord(col: 6, row: 6),
          GridCoord(col: 9, row: 1),
          GridCoord(col: 9, row: 7),
          GridCoord(col: 11, row: 2),
          GridCoord(col: 11, row: 6),
          GridCoord(col: 13, row: 3),
          GridCoord(col: 13, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 220,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
    Mission(
      id: 'terran_05',
      name: 'Terran Mission 5',
      briefingText: 'Terran command report: hold sector 5 and repel Xenos incursions.',
      playerFaction: Faction.terran,
      enemyFaction: Faction.xenos,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 8, row: 4),
          GridCoord(col: 8, row: 5),
          GridCoord(col: 14, row: 5),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 1, row: 2),
          GridCoord(col: 1, row: 6),
          GridCoord(col: 3, row: 1),
          GridCoord(col: 3, row: 7),
          GridCoord(col: 5, row: 2),
          GridCoord(col: 5, row: 6),
          GridCoord(col: 8, row: 1),
          GridCoord(col: 8, row: 7),
          GridCoord(col: 10, row: 2),
          GridCoord(col: 10, row: 6),
          GridCoord(col: 12, row: 3),
          GridCoord(col: 12, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 225,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
    Mission(
      id: 'terran_06',
      name: 'Terran Mission 6',
      briefingText: 'Terran command report: hold sector 6 and repel Synthari incursions.',
      playerFaction: Faction.terran,
      enemyFaction: Faction.synthari,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 2),
          GridCoord(col: 8, row: 2),
          GridCoord(col: 8, row: 6),
          GridCoord(col: 14, row: 6),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 2, row: 2),
          GridCoord(col: 2, row: 6),
          GridCoord(col: 4, row: 1),
          GridCoord(col: 4, row: 7),
          GridCoord(col: 6, row: 2),
          GridCoord(col: 6, row: 6),
          GridCoord(col: 9, row: 1),
          GridCoord(col: 9, row: 7),
          GridCoord(col: 11, row: 2),
          GridCoord(col: 11, row: 6),
          GridCoord(col: 13, row: 3),
          GridCoord(col: 13, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 230,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
    Mission(
      id: 'terran_07',
      name: 'Terran Mission 7',
      briefingText: 'Terran command report: hold sector 7 and repel Xenos incursions.',
      playerFaction: Faction.terran,
      enemyFaction: Faction.xenos,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 3),
          GridCoord(col: 8, row: 3),
          GridCoord(col: 8, row: 5),
          GridCoord(col: 14, row: 5),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 1, row: 2),
          GridCoord(col: 1, row: 6),
          GridCoord(col: 3, row: 1),
          GridCoord(col: 3, row: 7),
          GridCoord(col: 5, row: 2),
          GridCoord(col: 5, row: 6),
          GridCoord(col: 8, row: 1),
          GridCoord(col: 8, row: 7),
          GridCoord(col: 10, row: 2),
          GridCoord(col: 10, row: 6),
          GridCoord(col: 12, row: 3),
          GridCoord(col: 12, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 235,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
    Mission(
      id: 'terran_08',
      name: 'Terran Mission 8',
      briefingText: 'Terran command report: hold sector 8 and repel Synthari incursions.',
      playerFaction: Faction.terran,
      enemyFaction: Faction.synthari,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 8, row: 4),
          GridCoord(col: 8, row: 6),
          GridCoord(col: 14, row: 6),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 2, row: 2),
          GridCoord(col: 2, row: 6),
          GridCoord(col: 4, row: 1),
          GridCoord(col: 4, row: 7),
          GridCoord(col: 6, row: 2),
          GridCoord(col: 6, row: 6),
          GridCoord(col: 9, row: 1),
          GridCoord(col: 9, row: 7),
          GridCoord(col: 11, row: 2),
          GridCoord(col: 11, row: 6),
          GridCoord(col: 13, row: 3),
          GridCoord(col: 13, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 240,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
    Mission(
      id: 'terran_09',
      name: 'Terran Mission 9',
      briefingText: 'Terran command report: hold sector 9 and repel Xenos incursions.',
      playerFaction: Faction.terran,
      enemyFaction: Faction.xenos,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 2),
          GridCoord(col: 8, row: 2),
          GridCoord(col: 8, row: 5),
          GridCoord(col: 14, row: 5),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 1, row: 2),
          GridCoord(col: 1, row: 6),
          GridCoord(col: 3, row: 1),
          GridCoord(col: 3, row: 7),
          GridCoord(col: 5, row: 2),
          GridCoord(col: 5, row: 6),
          GridCoord(col: 8, row: 1),
          GridCoord(col: 8, row: 7),
          GridCoord(col: 10, row: 2),
          GridCoord(col: 10, row: 6),
          GridCoord(col: 12, row: 3),
          GridCoord(col: 12, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 245,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
    Mission(
      id: 'terran_10',
      name: 'Terran Mission 10',
      briefingText: 'Terran command report: hold sector 10 and repel Synthari incursions.',
      playerFaction: Faction.terran,
      enemyFaction: Faction.synthari,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 3),
          GridCoord(col: 8, row: 3),
          GridCoord(col: 8, row: 6),
          GridCoord(col: 14, row: 6),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 2, row: 2),
          GridCoord(col: 2, row: 6),
          GridCoord(col: 4, row: 1),
          GridCoord(col: 4, row: 7),
          GridCoord(col: 6, row: 2),
          GridCoord(col: 6, row: 6),
          GridCoord(col: 9, row: 1),
          GridCoord(col: 9, row: 7),
          GridCoord(col: 11, row: 2),
          GridCoord(col: 11, row: 6),
          GridCoord(col: 13, row: 3),
          GridCoord(col: 13, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 250,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
    Mission(
      id: 'synthari_01',
      name: 'Synthari Mission 1',
      briefingText: 'Synthari nexus transmission: hold sector 1 and repel Terran incursions.',
      playerFaction: Faction.synthari,
      enemyFaction: Faction.terran,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 3),
          GridCoord(col: 8, row: 3),
          GridCoord(col: 8, row: 5),
          GridCoord(col: 14, row: 5),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 1, row: 2),
          GridCoord(col: 1, row: 6),
          GridCoord(col: 3, row: 1),
          GridCoord(col: 3, row: 7),
          GridCoord(col: 5, row: 2),
          GridCoord(col: 5, row: 6),
          GridCoord(col: 8, row: 1),
          GridCoord(col: 8, row: 7),
          GridCoord(col: 10, row: 2),
          GridCoord(col: 10, row: 6),
          GridCoord(col: 12, row: 3),
          GridCoord(col: 12, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 205,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
    Mission(
      id: 'synthari_02',
      name: 'Synthari Mission 2',
      briefingText: 'Synthari nexus transmission: hold sector 2 and repel Xenos incursions.',
      playerFaction: Faction.synthari,
      enemyFaction: Faction.xenos,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 8, row: 4),
          GridCoord(col: 8, row: 6),
          GridCoord(col: 14, row: 6),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 2, row: 2),
          GridCoord(col: 2, row: 6),
          GridCoord(col: 4, row: 1),
          GridCoord(col: 4, row: 7),
          GridCoord(col: 6, row: 2),
          GridCoord(col: 6, row: 6),
          GridCoord(col: 9, row: 1),
          GridCoord(col: 9, row: 7),
          GridCoord(col: 11, row: 2),
          GridCoord(col: 11, row: 6),
          GridCoord(col: 13, row: 3),
          GridCoord(col: 13, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 210,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
    Mission(
      id: 'synthari_03',
      name: 'Synthari Mission 3',
      briefingText: 'Synthari nexus transmission: hold sector 3 and repel Terran incursions.',
      playerFaction: Faction.synthari,
      enemyFaction: Faction.terran,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 2),
          GridCoord(col: 8, row: 2),
          GridCoord(col: 8, row: 5),
          GridCoord(col: 14, row: 5),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 1, row: 2),
          GridCoord(col: 1, row: 6),
          GridCoord(col: 3, row: 1),
          GridCoord(col: 3, row: 7),
          GridCoord(col: 5, row: 2),
          GridCoord(col: 5, row: 6),
          GridCoord(col: 8, row: 1),
          GridCoord(col: 8, row: 7),
          GridCoord(col: 10, row: 2),
          GridCoord(col: 10, row: 6),
          GridCoord(col: 12, row: 3),
          GridCoord(col: 12, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 215,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
    Mission(
      id: 'synthari_04',
      name: 'Synthari Mission 4',
      briefingText: 'Synthari nexus transmission: hold sector 4 and repel Xenos incursions.',
      playerFaction: Faction.synthari,
      enemyFaction: Faction.xenos,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 3),
          GridCoord(col: 8, row: 3),
          GridCoord(col: 8, row: 6),
          GridCoord(col: 14, row: 6),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 2, row: 2),
          GridCoord(col: 2, row: 6),
          GridCoord(col: 4, row: 1),
          GridCoord(col: 4, row: 7),
          GridCoord(col: 6, row: 2),
          GridCoord(col: 6, row: 6),
          GridCoord(col: 9, row: 1),
          GridCoord(col: 9, row: 7),
          GridCoord(col: 11, row: 2),
          GridCoord(col: 11, row: 6),
          GridCoord(col: 13, row: 3),
          GridCoord(col: 13, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 220,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
    Mission(
      id: 'synthari_05',
      name: 'Synthari Mission 5',
      briefingText: 'Synthari nexus transmission: hold sector 5 and repel Terran incursions.',
      playerFaction: Faction.synthari,
      enemyFaction: Faction.terran,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 8, row: 4),
          GridCoord(col: 8, row: 5),
          GridCoord(col: 14, row: 5),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 1, row: 2),
          GridCoord(col: 1, row: 6),
          GridCoord(col: 3, row: 1),
          GridCoord(col: 3, row: 7),
          GridCoord(col: 5, row: 2),
          GridCoord(col: 5, row: 6),
          GridCoord(col: 8, row: 1),
          GridCoord(col: 8, row: 7),
          GridCoord(col: 10, row: 2),
          GridCoord(col: 10, row: 6),
          GridCoord(col: 12, row: 3),
          GridCoord(col: 12, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 225,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
    Mission(
      id: 'synthari_06',
      name: 'Synthari Mission 6',
      briefingText: 'Synthari nexus transmission: hold sector 6 and repel Xenos incursions.',
      playerFaction: Faction.synthari,
      enemyFaction: Faction.xenos,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 2),
          GridCoord(col: 8, row: 2),
          GridCoord(col: 8, row: 6),
          GridCoord(col: 14, row: 6),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 2, row: 2),
          GridCoord(col: 2, row: 6),
          GridCoord(col: 4, row: 1),
          GridCoord(col: 4, row: 7),
          GridCoord(col: 6, row: 2),
          GridCoord(col: 6, row: 6),
          GridCoord(col: 9, row: 1),
          GridCoord(col: 9, row: 7),
          GridCoord(col: 11, row: 2),
          GridCoord(col: 11, row: 6),
          GridCoord(col: 13, row: 3),
          GridCoord(col: 13, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 230,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
    Mission(
      id: 'synthari_07',
      name: 'Synthari Mission 7',
      briefingText: 'Synthari nexus transmission: hold sector 7 and repel Terran incursions.',
      playerFaction: Faction.synthari,
      enemyFaction: Faction.terran,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 3),
          GridCoord(col: 8, row: 3),
          GridCoord(col: 8, row: 5),
          GridCoord(col: 14, row: 5),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 1, row: 2),
          GridCoord(col: 1, row: 6),
          GridCoord(col: 3, row: 1),
          GridCoord(col: 3, row: 7),
          GridCoord(col: 5, row: 2),
          GridCoord(col: 5, row: 6),
          GridCoord(col: 8, row: 1),
          GridCoord(col: 8, row: 7),
          GridCoord(col: 10, row: 2),
          GridCoord(col: 10, row: 6),
          GridCoord(col: 12, row: 3),
          GridCoord(col: 12, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 235,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
    Mission(
      id: 'synthari_08',
      name: 'Synthari Mission 8',
      briefingText: 'Synthari nexus transmission: hold sector 8 and repel Xenos incursions.',
      playerFaction: Faction.synthari,
      enemyFaction: Faction.xenos,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 8, row: 4),
          GridCoord(col: 8, row: 6),
          GridCoord(col: 14, row: 6),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 2, row: 2),
          GridCoord(col: 2, row: 6),
          GridCoord(col: 4, row: 1),
          GridCoord(col: 4, row: 7),
          GridCoord(col: 6, row: 2),
          GridCoord(col: 6, row: 6),
          GridCoord(col: 9, row: 1),
          GridCoord(col: 9, row: 7),
          GridCoord(col: 11, row: 2),
          GridCoord(col: 11, row: 6),
          GridCoord(col: 13, row: 3),
          GridCoord(col: 13, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 240,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
    Mission(
      id: 'synthari_09',
      name: 'Synthari Mission 9',
      briefingText: 'Synthari nexus transmission: hold sector 9 and repel Terran incursions.',
      playerFaction: Faction.synthari,
      enemyFaction: Faction.terran,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 2),
          GridCoord(col: 8, row: 2),
          GridCoord(col: 8, row: 5),
          GridCoord(col: 14, row: 5),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 1, row: 2),
          GridCoord(col: 1, row: 6),
          GridCoord(col: 3, row: 1),
          GridCoord(col: 3, row: 7),
          GridCoord(col: 5, row: 2),
          GridCoord(col: 5, row: 6),
          GridCoord(col: 8, row: 1),
          GridCoord(col: 8, row: 7),
          GridCoord(col: 10, row: 2),
          GridCoord(col: 10, row: 6),
          GridCoord(col: 12, row: 3),
          GridCoord(col: 12, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 245,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
    Mission(
      id: 'synthari_10',
      name: 'Synthari Mission 10',
      briefingText: 'Synthari nexus transmission: hold sector 10 and repel Xenos incursions.',
      playerFaction: Faction.synthari,
      enemyFaction: Faction.xenos,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 3),
          GridCoord(col: 8, row: 3),
          GridCoord(col: 8, row: 6),
          GridCoord(col: 14, row: 6),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 2, row: 2),
          GridCoord(col: 2, row: 6),
          GridCoord(col: 4, row: 1),
          GridCoord(col: 4, row: 7),
          GridCoord(col: 6, row: 2),
          GridCoord(col: 6, row: 6),
          GridCoord(col: 9, row: 1),
          GridCoord(col: 9, row: 7),
          GridCoord(col: 11, row: 2),
          GridCoord(col: 11, row: 6),
          GridCoord(col: 13, row: 3),
          GridCoord(col: 13, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 250,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
    Mission(
      id: 'xenos_01',
      name: 'Xenos Mission 1',
      briefingText: 'Xenos brood imperative: hold sector 1 and repel Terran incursions.',
      playerFaction: Faction.xenos,
      enemyFaction: Faction.terran,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 3),
          GridCoord(col: 8, row: 3),
          GridCoord(col: 8, row: 5),
          GridCoord(col: 14, row: 5),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 1, row: 2),
          GridCoord(col: 1, row: 6),
          GridCoord(col: 3, row: 1),
          GridCoord(col: 3, row: 7),
          GridCoord(col: 5, row: 2),
          GridCoord(col: 5, row: 6),
          GridCoord(col: 8, row: 1),
          GridCoord(col: 8, row: 7),
          GridCoord(col: 10, row: 2),
          GridCoord(col: 10, row: 6),
          GridCoord(col: 12, row: 3),
          GridCoord(col: 12, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 205,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
    Mission(
      id: 'xenos_02',
      name: 'Xenos Mission 2',
      briefingText: 'Xenos brood imperative: hold sector 2 and repel Synthari incursions.',
      playerFaction: Faction.xenos,
      enemyFaction: Faction.synthari,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 8, row: 4),
          GridCoord(col: 8, row: 6),
          GridCoord(col: 14, row: 6),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 2, row: 2),
          GridCoord(col: 2, row: 6),
          GridCoord(col: 4, row: 1),
          GridCoord(col: 4, row: 7),
          GridCoord(col: 6, row: 2),
          GridCoord(col: 6, row: 6),
          GridCoord(col: 9, row: 1),
          GridCoord(col: 9, row: 7),
          GridCoord(col: 11, row: 2),
          GridCoord(col: 11, row: 6),
          GridCoord(col: 13, row: 3),
          GridCoord(col: 13, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 210,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
    Mission(
      id: 'xenos_03',
      name: 'Xenos Mission 3',
      briefingText: 'Xenos brood imperative: hold sector 3 and repel Terran incursions.',
      playerFaction: Faction.xenos,
      enemyFaction: Faction.terran,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 2),
          GridCoord(col: 8, row: 2),
          GridCoord(col: 8, row: 5),
          GridCoord(col: 14, row: 5),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 1, row: 2),
          GridCoord(col: 1, row: 6),
          GridCoord(col: 3, row: 1),
          GridCoord(col: 3, row: 7),
          GridCoord(col: 5, row: 2),
          GridCoord(col: 5, row: 6),
          GridCoord(col: 8, row: 1),
          GridCoord(col: 8, row: 7),
          GridCoord(col: 10, row: 2),
          GridCoord(col: 10, row: 6),
          GridCoord(col: 12, row: 3),
          GridCoord(col: 12, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 215,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
    Mission(
      id: 'xenos_04',
      name: 'Xenos Mission 4',
      briefingText: 'Xenos brood imperative: hold sector 4 and repel Synthari incursions.',
      playerFaction: Faction.xenos,
      enemyFaction: Faction.synthari,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 3),
          GridCoord(col: 8, row: 3),
          GridCoord(col: 8, row: 6),
          GridCoord(col: 14, row: 6),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 2, row: 2),
          GridCoord(col: 2, row: 6),
          GridCoord(col: 4, row: 1),
          GridCoord(col: 4, row: 7),
          GridCoord(col: 6, row: 2),
          GridCoord(col: 6, row: 6),
          GridCoord(col: 9, row: 1),
          GridCoord(col: 9, row: 7),
          GridCoord(col: 11, row: 2),
          GridCoord(col: 11, row: 6),
          GridCoord(col: 13, row: 3),
          GridCoord(col: 13, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 220,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
    Mission(
      id: 'xenos_05',
      name: 'Xenos Mission 5',
      briefingText: 'Xenos brood imperative: hold sector 5 and repel Terran incursions.',
      playerFaction: Faction.xenos,
      enemyFaction: Faction.terran,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 8, row: 4),
          GridCoord(col: 8, row: 5),
          GridCoord(col: 14, row: 5),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 1, row: 2),
          GridCoord(col: 1, row: 6),
          GridCoord(col: 3, row: 1),
          GridCoord(col: 3, row: 7),
          GridCoord(col: 5, row: 2),
          GridCoord(col: 5, row: 6),
          GridCoord(col: 8, row: 1),
          GridCoord(col: 8, row: 7),
          GridCoord(col: 10, row: 2),
          GridCoord(col: 10, row: 6),
          GridCoord(col: 12, row: 3),
          GridCoord(col: 12, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 225,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
    Mission(
      id: 'xenos_06',
      name: 'Xenos Mission 6',
      briefingText: 'Xenos brood imperative: hold sector 6 and repel Synthari incursions.',
      playerFaction: Faction.xenos,
      enemyFaction: Faction.synthari,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 2),
          GridCoord(col: 8, row: 2),
          GridCoord(col: 8, row: 6),
          GridCoord(col: 14, row: 6),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 2, row: 2),
          GridCoord(col: 2, row: 6),
          GridCoord(col: 4, row: 1),
          GridCoord(col: 4, row: 7),
          GridCoord(col: 6, row: 2),
          GridCoord(col: 6, row: 6),
          GridCoord(col: 9, row: 1),
          GridCoord(col: 9, row: 7),
          GridCoord(col: 11, row: 2),
          GridCoord(col: 11, row: 6),
          GridCoord(col: 13, row: 3),
          GridCoord(col: 13, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 230,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
    Mission(
      id: 'xenos_07',
      name: 'Xenos Mission 7',
      briefingText: 'Xenos brood imperative: hold sector 7 and repel Terran incursions.',
      playerFaction: Faction.xenos,
      enemyFaction: Faction.terran,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 3),
          GridCoord(col: 8, row: 3),
          GridCoord(col: 8, row: 5),
          GridCoord(col: 14, row: 5),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 1, row: 2),
          GridCoord(col: 1, row: 6),
          GridCoord(col: 3, row: 1),
          GridCoord(col: 3, row: 7),
          GridCoord(col: 5, row: 2),
          GridCoord(col: 5, row: 6),
          GridCoord(col: 8, row: 1),
          GridCoord(col: 8, row: 7),
          GridCoord(col: 10, row: 2),
          GridCoord(col: 10, row: 6),
          GridCoord(col: 12, row: 3),
          GridCoord(col: 12, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 235,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
    Mission(
      id: 'xenos_08',
      name: 'Xenos Mission 8',
      briefingText: 'Xenos brood imperative: hold sector 8 and repel Synthari incursions.',
      playerFaction: Faction.xenos,
      enemyFaction: Faction.synthari,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 8, row: 4),
          GridCoord(col: 8, row: 6),
          GridCoord(col: 14, row: 6),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 2, row: 2),
          GridCoord(col: 2, row: 6),
          GridCoord(col: 4, row: 1),
          GridCoord(col: 4, row: 7),
          GridCoord(col: 6, row: 2),
          GridCoord(col: 6, row: 6),
          GridCoord(col: 9, row: 1),
          GridCoord(col: 9, row: 7),
          GridCoord(col: 11, row: 2),
          GridCoord(col: 11, row: 6),
          GridCoord(col: 13, row: 3),
          GridCoord(col: 13, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 240,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
    Mission(
      id: 'xenos_09',
      name: 'Xenos Mission 9',
      briefingText: 'Xenos brood imperative: hold sector 9 and repel Terran incursions.',
      playerFaction: Faction.xenos,
      enemyFaction: Faction.terran,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 2),
          GridCoord(col: 8, row: 2),
          GridCoord(col: 8, row: 5),
          GridCoord(col: 14, row: 5),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 1, row: 2),
          GridCoord(col: 1, row: 6),
          GridCoord(col: 3, row: 1),
          GridCoord(col: 3, row: 7),
          GridCoord(col: 5, row: 2),
          GridCoord(col: 5, row: 6),
          GridCoord(col: 8, row: 1),
          GridCoord(col: 8, row: 7),
          GridCoord(col: 10, row: 2),
          GridCoord(col: 10, row: 6),
          GridCoord(col: 12, row: 3),
          GridCoord(col: 12, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 245,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
    Mission(
      id: 'xenos_10',
      name: 'Xenos Mission 10',
      briefingText: 'Xenos brood imperative: hold sector 10 and repel Synthari incursions.',
      playerFaction: Faction.xenos,
      enemyFaction: Faction.synthari,
      gridCols: 15,
      gridRows: 9,
      paths: [
        [
          GridCoord(col: 0, row: 4),
          GridCoord(col: 3, row: 4),
          GridCoord(col: 3, row: 3),
          GridCoord(col: 8, row: 3),
          GridCoord(col: 8, row: 6),
          GridCoord(col: 14, row: 6),
        ],
      ],
      buildableZones: [
        [
          GridCoord(col: 2, row: 2),
          GridCoord(col: 2, row: 6),
          GridCoord(col: 4, row: 1),
          GridCoord(col: 4, row: 7),
          GridCoord(col: 6, row: 2),
          GridCoord(col: 6, row: 6),
          GridCoord(col: 9, row: 1),
          GridCoord(col: 9, row: 7),
          GridCoord(col: 11, row: 2),
          GridCoord(col: 11, row: 6),
          GridCoord(col: 13, row: 3),
          GridCoord(col: 13, row: 5),
        ],

      ],
      waves: [
        Wave(
          waveNumber: 1,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 7, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 37.0,
        ),
        Wave(
          waveNumber: 2,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 9, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 4, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 44.0,
        ),
        Wave(
          waveNumber: 3,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 11, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 2, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 51.0,
        ),
        Wave(
          waveNumber: 4,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 13, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 6, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 1, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 58.0,
        ),
        Wave(
          waveNumber: 5,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 15, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 65.0,
        ),
        Wave(
          waveNumber: 6,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 17, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 8, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 3, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 72.0,
        ),
        Wave(
          waveNumber: 7,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 19, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 79.0,
        ),
        Wave(
          waveNumber: 8,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 21, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 10, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 2, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 86.0,
        ),
        Wave(
          waveNumber: 9,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 23, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 4, spawnInterval: 1.8, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 93.0,
        ),
        Wave(
          waveNumber: 10,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 25, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 12, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 100.0,
        ),
        Wave(
          waveNumber: 11,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 27, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 107.0,
        ),
        Wave(
          waveNumber: 12,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 29, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 14, spawnInterval: 0.45, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 5, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.healer, count: 3, spawnInterval: 1.4, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 114.0,
        ),
        Wave(
          waveNumber: 13,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 31, spawnInterval: 0.7, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 121.0,
        ),
        Wave(
          waveNumber: 14,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 33, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.runner, count: 16, spawnInterval: 0.45, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 128.0,
        ),
        Wave(
          waveNumber: 15,
          groups: [
            WaveGroup(type: EnemyType.grunt, count: 35, spawnInterval: 0.7, pathIndex: 0),
            WaveGroup(type: EnemyType.tank, count: 6, spawnInterval: 1.8, pathIndex: 0),
            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),
            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),
          ],
          timeBetweenGroups: 1.4,
          baseReward: 135.0,
        ),
      ],
      startingGold: 250,
      startingLives: 20,
      difficulties: {
        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),
        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),
        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),
      },
    ),
  ];
}
