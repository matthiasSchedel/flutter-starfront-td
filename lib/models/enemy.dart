import 'package:freezed_annotation/freezed_annotation.dart';

part 'enemy.freezed.dart';
part 'enemy.g.dart';

enum EnemyType { grunt, runner, tank, shielded, healer, boss }

enum ResistanceType { physical, energy, biological }

@freezed
abstract class EnemyDefinition with _$EnemyDefinition {
  const factory EnemyDefinition({
    required String id,
    required EnemyType type,
    required double hp,
    required double speed,
    required double armor,
    required ResistanceType resistanceType,
    required int goldReward,
    @Default(0) double shield,
    @Default(0) double healingPerSecond,
  }) = _EnemyDefinition;

  factory EnemyDefinition.fromJson(Map<String, Object?> json) =>
      _$EnemyDefinitionFromJson(json);
}
