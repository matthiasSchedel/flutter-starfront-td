// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MissionProgress _$MissionProgressFromJson(Map<String, dynamic> json) =>
    _MissionProgress(
      unlocked: json['unlocked'] as bool,
      bestStars: (json['bestStars'] as num).toInt(),
      bestStarsPerDifficulty:
          (json['bestStarsPerDifficulty'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ) ??
          const <String, int>{},
      bestScore: (json['bestScore'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$MissionProgressToJson(_MissionProgress instance) =>
    <String, dynamic>{
      'unlocked': instance.unlocked,
      'bestStars': instance.bestStars,
      'bestStarsPerDifficulty': instance.bestStarsPerDifficulty,
      'bestScore': instance.bestScore,
    };

_PlayerProfile _$PlayerProfileFromJson(
  Map<String, dynamic> json,
) => _PlayerProfile(
  techPoints: (json['techPoints'] as num).toInt(),
  selectedFaction: $enumDecode(_$FactionEnumMap, json['selectedFaction']),
  selectedDifficulty:
      $enumDecodeNullable(_$DifficultyEnumMap, json['selectedDifficulty']) ??
      Difficulty.normal,
  missionProgress:
      (json['missionProgress'] as Map<String, dynamic>?)?.map(
        (k, e) =>
            MapEntry(k, MissionProgress.fromJson(e as Map<String, dynamic>)),
      ) ??
      const <String, MissionProgress>{},
  labUpgrades:
      (json['labUpgrades'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ) ??
      const <String, int>{},
  towerBranchChoices:
      (json['towerBranchChoices'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      const <String, String>{},
);

Map<String, dynamic> _$PlayerProfileToJson(_PlayerProfile instance) =>
    <String, dynamic>{
      'techPoints': instance.techPoints,
      'selectedFaction': _$FactionEnumMap[instance.selectedFaction]!,
      'selectedDifficulty': _$DifficultyEnumMap[instance.selectedDifficulty]!,
      'missionProgress': instance.missionProgress,
      'labUpgrades': instance.labUpgrades,
      'towerBranchChoices': instance.towerBranchChoices,
    };

const _$FactionEnumMap = {
  Faction.terran: 'terran',
  Faction.synthari: 'synthari',
  Faction.xenos: 'xenos',
};

const _$DifficultyEnumMap = {
  Difficulty.normal: 'normal',
  Difficulty.hard: 'hard',
  Difficulty.nightmare: 'nightmare',
};
