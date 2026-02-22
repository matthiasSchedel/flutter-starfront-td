// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ability.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AbilityDefinition _$AbilityDefinitionFromJson(Map<String, dynamic> json) =>
    _AbilityDefinition(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      targetType: $enumDecode(_$AbilityTargetTypeEnumMap, json['targetType']),
      cooldownSeconds: (json['cooldownSeconds'] as num).toDouble(),
      effectType: json['effectType'] as String,
      faction: $enumDecodeNullable(_$FactionEnumMap, json['faction']),
    );

Map<String, dynamic> _$AbilityDefinitionToJson(_AbilityDefinition instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'targetType': _$AbilityTargetTypeEnumMap[instance.targetType]!,
      'cooldownSeconds': instance.cooldownSeconds,
      'effectType': instance.effectType,
      'faction': _$FactionEnumMap[instance.faction],
    };

const _$AbilityTargetTypeEnumMap = {
  AbilityTargetType.area: 'area',
  AbilityTargetType.singleTower: 'singleTower',
  AbilityTargetType.global: 'global',
};

const _$FactionEnumMap = {
  Faction.terran: 'terran',
  Faction.synthari: 'synthari',
  Faction.xenos: 'xenos',
};
