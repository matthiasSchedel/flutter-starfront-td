import 'package:flame/components.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:starfront_td/game/components/enemy_component.dart';
import 'package:starfront_td/models/enemy.dart';

void main() {
  test('50+ enemy update perf smoke', () {
    final enemies = List.generate(60, (index) {
      return EnemyComponent(
        definition: const EnemyDefinition(
          id: 'grunt',
          type: EnemyType.grunt,
          hp: 80,
          speed: 2,
          armor: 0,
          resistanceType: ResistanceType.physical,
          goldReward: 1,
        ),
        path: [Vector2.zero(), Vector2(600, 0)],
        spriteAssetPath: null,
        onReachEnd: () {},
        onDeath: () {},
        enemyProvider: () => const [],
        radius: 6,
      )..position = Vector2.zero();
    });

    final sw = Stopwatch()..start();
    for (var frame = 0; frame < 300; frame++) {
      for (final enemy in enemies) {
        enemy.update(1 / 60);
      }
    }
    sw.stop();

    expect(sw.elapsedMilliseconds, lessThan(2000));
  });
}
