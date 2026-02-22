// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wave.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WaveGroup _$WaveGroupFromJson(Map<String, dynamic> json) => _WaveGroup(
  type: $enumDecode(_$EnemyTypeEnumMap, json['type']),
  count: (json['count'] as num).toInt(),
  spawnInterval: (json['spawnInterval'] as num).toDouble(),
  pathIndex: (json['pathIndex'] as num).toInt(),
);

Map<String, dynamic> _$WaveGroupToJson(_WaveGroup instance) =>
    <String, dynamic>{
      'type': _$EnemyTypeEnumMap[instance.type]!,
      'count': instance.count,
      'spawnInterval': instance.spawnInterval,
      'pathIndex': instance.pathIndex,
    };

const _$EnemyTypeEnumMap = {
  EnemyType.grunt: 'grunt',
  EnemyType.runner: 'runner',
  EnemyType.tank: 'tank',
  EnemyType.shielded: 'shielded',
  EnemyType.healer: 'healer',
  EnemyType.boss: 'boss',
};

_Wave _$WaveFromJson(Map<String, dynamic> json) => _Wave(
  waveNumber: (json['waveNumber'] as num).toInt(),
  groups: (json['groups'] as List<dynamic>)
      .map((e) => WaveGroup.fromJson(e as Map<String, dynamic>))
      .toList(),
  timeBetweenGroups: (json['timeBetweenGroups'] as num).toDouble(),
  baseReward: (json['baseReward'] as num).toDouble(),
);

Map<String, dynamic> _$WaveToJson(_Wave instance) => <String, dynamic>{
  'waveNumber': instance.waveNumber,
  'groups': instance.groups,
  'timeBetweenGroups': instance.timeBetweenGroups,
  'baseReward': instance.baseReward,
};
