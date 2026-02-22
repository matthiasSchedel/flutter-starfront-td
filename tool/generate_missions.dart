import 'dart:convert';
import 'dart:io';

const _outputPath = 'lib/config/generated/mission_generated_data.dart';
const _templatePath = 'tool/mission_templates/faction_arcs.json';

class _FactionTemplate {
  const _FactionTemplate({
    required this.id,
    required this.enemyCycle,
    required this.briefingPrefix,
  });

  final String id;
  final List<String> enemyCycle;
  final String briefingPrefix;
}

String generateMissionDataSource() {
  final templates = _loadTemplates();
  final out = StringBuffer()
    ..writeln("import '../../models/faction.dart';")
    ..writeln("import '../../models/enemy.dart';")
    ..writeln("import '../../models/mission.dart';")
    ..writeln("import '../../models/wave.dart';")
    ..writeln()
    ..writeln('class MissionGeneratedData {')
    ..writeln('  const MissionGeneratedData._();')
    ..writeln()
    ..writeln('  static const List<Mission> all = [');

  for (final template in templates) {
    for (var i = 1; i <= 10; i++) {
      final missionId = '${template.id}_${i.toString().padLeft(2, '0')}';
      final enemyId = template.enemyCycle[(i - 1) % template.enemyCycle.length];
      final pathTop = 2 + (i % 3);
      final pathBottom = 6 - (i % 2);

      out
        ..writeln('    Mission(')
        ..writeln("      id: '$missionId',")
        ..writeln("      name: '${_title(template.id)} Mission $i',")
        ..writeln(
          "      briefingText: '${template.briefingPrefix}: hold sector $i and repel ${_title(enemyId)} incursions.',",
        )
        ..writeln('      playerFaction: Faction.${template.id},')
        ..writeln('      enemyFaction: Faction.$enemyId,')
        ..writeln('      gridCols: 15,')
        ..writeln('      gridRows: 9,')
        ..writeln('      paths: [')
        ..writeln('        [')
        ..writeln('          GridCoord(col: 0, row: 4),')
        ..writeln('          GridCoord(col: 3, row: 4),')
        ..writeln('          GridCoord(col: 3, row: $pathTop),')
        ..writeln('          GridCoord(col: 8, row: $pathTop),')
        ..writeln('          GridCoord(col: 8, row: $pathBottom),')
        ..writeln('          GridCoord(col: 14, row: $pathBottom),')
        ..writeln('        ],')
        ..writeln('      ],')
        ..writeln('      buildableZones: [')
        ..writeln(_buildableZoneForMission(i))
        ..writeln('      ],')
        ..writeln('      waves: [');

      for (var wave = 1; wave <= 15; wave++) {
        out
          ..writeln('        Wave(')
          ..writeln('          waveNumber: $wave,')
          ..writeln('          groups: [')
          ..writeln(
            '            WaveGroup(type: EnemyType.grunt, count: ${5 + wave * 2}, spawnInterval: 0.7, pathIndex: 0),',
          );

        if (wave % 2 == 0) {
          out.writeln(
            '            WaveGroup(type: EnemyType.runner, count: ${2 + wave}, spawnInterval: 0.45, pathIndex: 0),',
          );
        }

        if (wave % 3 == 0) {
          out.writeln(
            '            WaveGroup(type: EnemyType.tank, count: ${1 + (wave ~/ 3)}, spawnInterval: 1.8, pathIndex: 0),',
          );
        }

        if (wave % 4 == 0) {
          out.writeln(
            '            WaveGroup(type: EnemyType.healer, count: ${wave ~/ 4}, spawnInterval: 1.4, pathIndex: 0),',
          );
        }

        if (wave % 5 == 0) {
          out.writeln(
            '            WaveGroup(type: EnemyType.shielded, count: 2, spawnInterval: 1.1, pathIndex: 0),',
          );
          out.writeln(
            '            WaveGroup(type: EnemyType.boss, count: 1, spawnInterval: 0.1, pathIndex: 0),',
          );
        }

        out
          ..writeln('          ],')
          ..writeln('          timeBetweenGroups: 1.4,')
          ..writeln(
            '          baseReward: ${(30 + wave * 7).toDouble().toStringAsFixed(1)},',
          )
          ..writeln('        ),');
      }

      out
        ..writeln('      ],')
        ..writeln('      startingGold: ${200 + (i * 5)},')
        ..writeln('      startingLives: 20,')
        ..writeln('      difficulties: {')
        ..writeln(
          '        Difficulty.normal: DifficultyModifier(enemyHpMultiplier: 1.0, enemySpeedMultiplier: 1.0, goldMultiplier: 1.0, techPointMultiplier: 1.0),',
        )
        ..writeln(
          '        Difficulty.hard: DifficultyModifier(enemyHpMultiplier: 1.4, enemySpeedMultiplier: 1.1, goldMultiplier: 0.9, techPointMultiplier: 1.5),',
        )
        ..writeln(
          '        Difficulty.nightmare: DifficultyModifier(enemyHpMultiplier: 2.0, enemySpeedMultiplier: 1.2, goldMultiplier: 0.8, techPointMultiplier: 2.0),',
        )
        ..writeln('      },')
        ..writeln('    ),');
    }
  }

  out
    ..writeln('  ];')
    ..writeln('}');

  return out.toString();
}

List<_FactionTemplate> _loadTemplates() {
  final raw = File(_templatePath).readAsStringSync();
  final decoded = jsonDecode(raw) as Map<String, dynamic>;
  final factions = decoded['factions'] as List<dynamic>;
  return factions
      .map((dynamic item) {
        final map = item as Map<String, dynamic>;
        return _FactionTemplate(
          id: map['id'] as String,
          enemyCycle: (map['enemy_cycle'] as List<dynamic>).cast<String>(),
          briefingPrefix: map['briefing_prefix'] as String,
        );
      })
      .toList(growable: false);
}

String _title(String input) =>
    '${input[0].toUpperCase()}${input.substring(1).toLowerCase()}';

String _buildableZoneForMission(int index) {
  const base = [
    (2, 2),
    (2, 6),
    (4, 1),
    (4, 7),
    (6, 2),
    (6, 6),
    (9, 1),
    (9, 7),
    (11, 2),
    (11, 6),
    (13, 3),
    (13, 5),
  ];

  final offset = index % 2;
  final lines = StringBuffer();
  lines.writeln('        [');
  for (final (col, row) in base) {
    lines.writeln('          GridCoord(col: ${col - offset}, row: $row),');
  }
  lines.writeln('        ],');
  return lines.toString();
}

Future<void> main() async {
  final source = generateMissionDataSource();
  final file = File(_outputPath);
  await file.create(recursive: true);
  await file.writeAsString(source);
  stdout.writeln('Generated $_outputPath');
}
