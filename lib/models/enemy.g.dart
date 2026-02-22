// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'enemy.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EnemyDefinition _$EnemyDefinitionFromJson(Map<String, dynamic> json) =>
    _EnemyDefinition(
      id: json['id'] as String,
      type: $enumDecode(_$EnemyTypeEnumMap, json['type']),
      hp: (json['hp'] as num).toDouble(),
      speed: (json['speed'] as num).toDouble(),
      armor: (json['armor'] as num).toDouble(),
      resistanceType: $enumDecode(
        _$ResistanceTypeEnumMap,
        json['resistanceType'],
      ),
      goldReward: (json['goldReward'] as num).toInt(),
      shield: (json['shield'] as num?)?.toDouble() ?? 0,
      healingPerSecond: (json['healingPerSecond'] as num?)?.toDouble() ?? 0,
    );

Map<String, dynamic> _$EnemyDefinitionToJson(_EnemyDefinition instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': _$EnemyTypeEnumMap[instance.type]!,
      'hp': instance.hp,
      'speed': instance.speed,
      'armor': instance.armor,
      'resistanceType': _$ResistanceTypeEnumMap[instance.resistanceType]!,
      'goldReward': instance.goldReward,
      'shield': instance.shield,
      'healingPerSecond': instance.healingPerSecond,
    };

const _$EnemyTypeEnumMap = {
  EnemyType.grunt: 'grunt',
  EnemyType.runner: 'runner',
  EnemyType.tank: 'tank',
  EnemyType.shielded: 'shielded',
  EnemyType.healer: 'healer',
  EnemyType.boss: 'boss',
};

const _$ResistanceTypeEnumMap = {
  ResistanceType.physical: 'physical',
  ResistanceType.energy: 'energy',
  ResistanceType.biological: 'biological',
};
