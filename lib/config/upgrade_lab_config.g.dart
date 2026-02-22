// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upgrade_lab_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LabUpgrade _$LabUpgradeFromJson(Map<String, dynamic> json) => _LabUpgrade(
  id: json['id'] as String,
  category: json['category'] as String,
  name: json['name'] as String,
  costs: (json['costs'] as List<dynamic>)
      .map((e) => (e as num).toInt())
      .toList(),
  values: (json['values'] as List<dynamic>)
      .map((e) => (e as num).toDouble())
      .toList(),
);

Map<String, dynamic> _$LabUpgradeToJson(_LabUpgrade instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category': instance.category,
      'name': instance.name,
      'costs': instance.costs,
      'values': instance.values,
    };
