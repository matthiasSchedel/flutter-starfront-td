// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tower.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TowerDefinition _$TowerDefinitionFromJson(Map<String, dynamic> json) =>
    _TowerDefinition(
      id: json['id'] as String,
      faction: $enumDecode(_$FactionEnumMap, json['faction']),
      name: json['name'] as String,
      archetype: $enumDecode(_$TowerArchetypeEnumMap, json['archetype']),
      baseCost: (json['baseCost'] as num).toInt(),
      baseStats:
          (json['baseStats'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toDouble()),
          ) ??
          const <String, double>{},
      upgradeRoot: UpgradeNode.fromJson(
        json['upgradeRoot'] as Map<String, dynamic>,
      ),
      placeholderColor: json['placeholderColor'] as String,
      defaultTargeting: json['defaultTargeting'] as String? ?? 'nearest',
    );

Map<String, dynamic> _$TowerDefinitionToJson(_TowerDefinition instance) =>
    <String, dynamic>{
      'id': instance.id,
      'faction': _$FactionEnumMap[instance.faction]!,
      'name': instance.name,
      'archetype': _$TowerArchetypeEnumMap[instance.archetype]!,
      'baseCost': instance.baseCost,
      'baseStats': instance.baseStats,
      'upgradeRoot': instance.upgradeRoot,
      'placeholderColor': instance.placeholderColor,
      'defaultTargeting': instance.defaultTargeting,
    };

const _$FactionEnumMap = {
  Faction.terran: 'terran',
  Faction.synthari: 'synthari',
  Faction.xenos: 'xenos',
};

const _$TowerArchetypeEnumMap = {
  TowerArchetype.fastSingleTarget: 'fastSingleTarget',
  TowerArchetype.slowAoe: 'slowAoe',
  TowerArchetype.support: 'support',
  TowerArchetype.summon: 'summon',
};
