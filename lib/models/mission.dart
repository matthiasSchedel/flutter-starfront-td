import 'package:freezed_annotation/freezed_annotation.dart';

import 'faction.dart';
import 'wave.dart';

part 'mission.freezed.dart';
part 'mission.g.dart';

@freezed
abstract class GridCoord with _$GridCoord {
  const factory GridCoord({required int col, required int row}) = _GridCoord;

  factory GridCoord.fromJson(Map<String, Object?> json) =>
      _$GridCoordFromJson(json);
}

enum Difficulty { normal, hard, nightmare }

@freezed
abstract class DifficultyModifier with _$DifficultyModifier {
  const factory DifficultyModifier({
    required double enemyHpMultiplier,
    required double enemySpeedMultiplier,
    required double goldMultiplier,
    required double techPointMultiplier,
  }) = _DifficultyModifier;

  factory DifficultyModifier.fromJson(Map<String, Object?> json) =>
      _$DifficultyModifierFromJson(json);
}

@freezed
abstract class Mission with _$Mission {
  const factory Mission({
    required String id,
    required String name,
    required String briefingText,
    required Faction playerFaction,
    required Faction enemyFaction,
    required int gridCols,
    required int gridRows,
    required List<List<GridCoord>> paths,
    required List<List<GridCoord>> buildableZones,
    required List<Wave> waves,
    required int startingGold,
    required int startingLives,
    required Map<Difficulty, DifficultyModifier> difficulties,
  }) = _Mission;

  factory Mission.fromJson(Map<String, Object?> json) =>
      _$MissionFromJson(json);
}
