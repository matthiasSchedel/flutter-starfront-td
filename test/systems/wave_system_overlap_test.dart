import 'package:flutter_test/flutter_test.dart';
import 'package:starfront_td/game/systems/wave_system.dart';
import 'package:starfront_td/models/enemy.dart';
import 'package:starfront_td/models/wave.dart';

void main() {
  test('early send starts overlapping next wave', () {
    final spawns = <String>[];

    final waves = [
      const Wave(
        waveNumber: 1,
        groups: [
          WaveGroup(
            type: EnemyType.grunt,
            count: 3,
            spawnInterval: 0.1,
            pathIndex: 0,
          ),
        ],
        timeBetweenGroups: 1,
        baseReward: 10,
      ),
      const Wave(
        waveNumber: 2,
        groups: [
          WaveGroup(
            type: EnemyType.runner,
            count: 3,
            spawnInterval: 0.1,
            pathIndex: 0,
          ),
        ],
        timeBetweenGroups: 1,
        baseReward: 20,
      ),
    ];

    final waveSystem = WaveSystem(
      waves: waves,
      spawnEnemy: (group, waveNumber) {
        spawns.add('w$waveNumber-${group.type.name}');
      },
      onWaveComplete: (_) {},
    );

    waveSystem.start();
    waveSystem.update(0.11);
    expect(waveSystem.canSendEarly, isTrue);

    final remaining = waveSystem.sendNextWaveEarly();
    expect(remaining, greaterThan(0));

    waveSystem.update(0.11);
    expect(spawns.any((entry) => entry.startsWith('w1')), isTrue);
    expect(spawns.any((entry) => entry.startsWith('w2')), isTrue);
  });
}
