// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upgrade_node.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UpgradeNode _$UpgradeNodeFromJson(Map<String, dynamic> json) => _UpgradeNode(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  tier: (json['tier'] as num).toInt(),
  goldCost: (json['goldCost'] as num).toInt(),
  statModifiers:
      (json['statModifiers'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ) ??
      const <String, double>{},
  specialMechanic: json['specialMechanic'] as String?,
  childNodeIds:
      (json['childNodeIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  parentNodeId: json['parentNodeId'] as String?,
  spriteKey: json['spriteKey'] as String?,
);

Map<String, dynamic> _$UpgradeNodeToJson(_UpgradeNode instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'tier': instance.tier,
      'goldCost': instance.goldCost,
      'statModifiers': instance.statModifiers,
      'specialMechanic': instance.specialMechanic,
      'childNodeIds': instance.childNodeIds,
      'parentNodeId': instance.parentNodeId,
      'spriteKey': instance.spriteKey,
    };
