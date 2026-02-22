class BalanceCalculator {
  const BalanceCalculator._();

  static double scaledEnemyHp({
    required double baseHp,
    required int waveNumber,
    required double difficultyMultiplier,
  }) {
    final waveScale = 1 + ((waveNumber - 1) * 0.15);
    return baseHp * waveScale * difficultyMultiplier;
  }

  static int techPointsReward({
    required int stars,
    required double multiplier,
  }) {
    return (stars * 10 * multiplier).round();
  }
}
