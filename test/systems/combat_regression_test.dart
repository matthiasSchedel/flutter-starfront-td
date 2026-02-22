import 'package:flame/components.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:starfront_td/game/components/enemy_component.dart';
import 'package:starfront_td/models/enemy.dart';

EnemyComponent _enemy({required EnemyDefinition definition}) {
  return EnemyComponent(
    definition: definition,
    path: [Vector2.zero(), Vector2(100, 0)],
    spriteAssetPath: null,
    onReachEnd: () {},
    onDeath: () {},
    enemyProvider: () => const [],
    radius: 8,
  );
}

void main() {
  test('shield absorbs damage before hp', () {
    final enemy = _enemy(
      definition: const EnemyDefinition(
        id: 'shielded',
        type: EnemyType.shielded,
        hp: 100,
        speed: 1,
        armor: 0,
        resistanceType: ResistanceType.energy,
        goldReward: 1,
        shield: 30,
      ),
    );

    enemy.applyDamage(20, damageType: 'physical');
    expect(enemy.currentHp, 100);

    enemy.applyDamage(20, damageType: 'physical');
    expect(enemy.currentHp, lessThan(100));
  });

  test('resistance reduces matching damage type', () {
    final enemy = _enemy(
      definition: const EnemyDefinition(
        id: 'energy_resist',
        type: EnemyType.grunt,
        hp: 100,
        speed: 1,
        armor: 0,
        resistanceType: ResistanceType.energy,
        goldReward: 1,
      ),
    );

    enemy.applyDamage(50, damageType: 'energy');
    final hpAfterEnergy = enemy.currentHp;

    final baseline = _enemy(
      definition: const EnemyDefinition(
        id: 'neutral',
        type: EnemyType.grunt,
        hp: 100,
        speed: 1,
        armor: 0,
        resistanceType: ResistanceType.physical,
        goldReward: 1,
      ),
    );
    baseline.applyDamage(50, damageType: 'energy');

    expect(hpAfterEnergy, greaterThan(baseline.currentHp));
  });
}
