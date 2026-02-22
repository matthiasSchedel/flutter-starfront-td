import 'package:freezed_annotation/freezed_annotation.dart';

import 'enemy.dart';

part 'wave.freezed.dart';
part 'wave.g.dart';

@freezed
abstract class WaveGroup with _$WaveGroup {
  const factory WaveGroup({
    required EnemyType type,
    required int count,
    required double spawnInterval,
    required int pathIndex,
  }) = _WaveGroup;

  factory WaveGroup.fromJson(Map<String, Object?> json) =>
      _$WaveGroupFromJson(json);
}

@freezed
abstract class Wave with _$Wave {
  const factory Wave({
    required int waveNumber,
    required List<WaveGroup> groups,
    required double timeBetweenGroups,
    required double baseReward,
  }) = _Wave;

  factory Wave.fromJson(Map<String, Object?> json) => _$WaveFromJson(json);
}
