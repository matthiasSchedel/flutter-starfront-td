import 'package:freezed_annotation/freezed_annotation.dart';

import 'faction.dart';

part 'ability.freezed.dart';
part 'ability.g.dart';

enum AbilityTargetType { area, singleTower, global }

@freezed
abstract class AbilityDefinition with _$AbilityDefinition {
  const factory AbilityDefinition({
    required String id,
    required String name,
    required String description,
    required AbilityTargetType targetType,
    required double cooldownSeconds,
    required String effectType,
    Faction? faction,
  }) = _AbilityDefinition;

  factory AbilityDefinition.fromJson(Map<String, Object?> json) =>
      _$AbilityDefinitionFromJson(json);
}
