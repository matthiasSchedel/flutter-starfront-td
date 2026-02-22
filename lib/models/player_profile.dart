import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

import 'faction.dart';
import 'mission.dart';

part 'player_profile.freezed.dart';
part 'player_profile.g.dart';

@freezed
abstract class MissionProgress with _$MissionProgress {
  const factory MissionProgress({
    required bool unlocked,
    required int bestStars,
    @Default(<String, int>{}) Map<String, int> bestStarsPerDifficulty,
    @Default(0) int bestScore,
  }) = _MissionProgress;

  factory MissionProgress.fromJson(Map<String, Object?> json) =>
      _$MissionProgressFromJson(json);
}

@freezed
abstract class PlayerProfile with _$PlayerProfile {
  const factory PlayerProfile({
    required int techPoints,
    required Faction selectedFaction,
    @Default(Difficulty.normal) Difficulty selectedDifficulty,
    @Default(<String, MissionProgress>{})
    Map<String, MissionProgress> missionProgress,
    @Default(<String, int>{}) Map<String, int> labUpgrades,
    @Default(<String, String>{}) Map<String, String> towerBranchChoices,
  }) = _PlayerProfile;

  factory PlayerProfile.fromJson(Map<String, Object?> json) =>
      _$PlayerProfileFromJson(json);
}

class FactionAdapter extends TypeAdapter<Faction> {
  @override
  final int typeId = 0;

  @override
  Faction read(BinaryReader reader) {
    return Faction.values[reader.readInt()];
  }

  @override
  void write(BinaryWriter writer, Faction obj) {
    writer.writeInt(obj.index);
  }
}
