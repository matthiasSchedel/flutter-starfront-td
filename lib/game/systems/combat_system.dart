import '../../models/enemy.dart';

class CombatSystem {
  const CombatSystem();

  double calculateDamage({
    required double incomingDamage,
    required EnemyDefinition enemyDefinition,
    required String damageType,
  }) {
    final base = incomingDamage - enemyDefinition.armor;
    final resistanceFactor = switch (enemyDefinition.resistanceType) {
      ResistanceType.physical when damageType == 'physical' => 0.8,
      ResistanceType.energy when damageType == 'energy' => 0.8,
      ResistanceType.biological when damageType == 'biological' => 0.8,
      _ => 1.0,
    };
    return (base * resistanceFactor).clamp(1, 99999).toDouble();
  }
}
