// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mission.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GridCoord _$GridCoordFromJson(Map<String, dynamic> json) => _GridCoord(
  col: (json['col'] as num).toInt(),
  row: (json['row'] as num).toInt(),
);

Map<String, dynamic> _$GridCoordToJson(_GridCoord instance) =>
    <String, dynamic>{'col': instance.col, 'row': instance.row};

_DifficultyModifier _$DifficultyModifierFromJson(Map<String, dynamic> json) =>
    _DifficultyModifier(
      enemyHpMultiplier: (json['enemyHpMultiplier'] as num).toDouble(),
      enemySpeedMultiplier: (json['enemySpeedMultiplier'] as num).toDouble(),
      goldMultiplier: (json['goldMultiplier'] as num).toDouble(),
      techPointMultiplier: (json['techPointMultiplier'] as num).toDouble(),
    );

Map<String, dynamic> _$DifficultyModifierToJson(_DifficultyModifier instance) =>
    <String, dynamic>{
      'enemyHpMultiplier': instance.enemyHpMultiplier,
      'enemySpeedMultiplier': instance.enemySpeedMultiplier,
      'goldMultiplier': instance.goldMultiplier,
      'techPointMultiplier': instance.techPointMultiplier,
    };

_Mission _$MissionFromJson(Map<String, dynamic> json) => _Mission(
  id: json['id'] as String,
  name: json['name'] as String,
  briefingText: json['briefingText'] as String,
  playerFaction: $enumDecode(_$FactionEnumMap, json['playerFaction']),
  enemyFaction: $enumDecode(_$FactionEnumMap, json['enemyFaction']),
  gridCols: (json['gridCols'] as num).toInt(),
  gridRows: (json['gridRows'] as num).toInt(),
  paths: (json['paths'] as List<dynamic>)
      .map(
        (e) => (e as List<dynamic>)
            .map((e) => GridCoord.fromJson(e as Map<String, dynamic>))
            .toList(),
      )
      .toList(),
  buildableZones: (json['buildableZones'] as List<dynamic>)
      .map(
        (e) => (e as List<dynamic>)
            .map((e) => GridCoord.fromJson(e as Map<String, dynamic>))
            .toList(),
      )
      .toList(),
  waves: (json['waves'] as List<dynamic>)
      .map((e) => Wave.fromJson(e as Map<String, dynamic>))
      .toList(),
  startingGold: (json['startingGold'] as num).toInt(),
  startingLives: (json['startingLives'] as num).toInt(),
  difficulties: (json['difficulties'] as Map<String, dynamic>).map(
    (k, e) => MapEntry(
      $enumDecode(_$DifficultyEnumMap, k),
      DifficultyModifier.fromJson(e as Map<String, dynamic>),
    ),
  ),
);

Map<String, dynamic> _$MissionToJson(_Mission instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'briefingText': instance.briefingText,
  'playerFaction': _$FactionEnumMap[instance.playerFaction]!,
  'enemyFaction': _$FactionEnumMap[instance.enemyFaction]!,
  'gridCols': instance.gridCols,
  'gridRows': instance.gridRows,
  'paths': instance.paths,
  'buildableZones': instance.buildableZones,
  'waves': instance.waves,
  'startingGold': instance.startingGold,
  'startingLives': instance.startingLives,
  'difficulties': instance.difficulties.map(
    (k, e) => MapEntry(_$DifficultyEnumMap[k]!, e),
  ),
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
