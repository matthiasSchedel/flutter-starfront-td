import '../../config/game_config.dart';

class EconomySystem {
  EconomySystem({required int startingGold}) : _gold = startingGold;

  int _gold;

  int get gold => _gold;

  bool canAfford(int cost) => _gold >= cost;

  bool deductGold(int amount) {
    if (amount > _gold) {
      return false;
    }
    _gold -= amount;
    return true;
  }

  void addGold(int amount) {
    _gold += amount;
  }

  int sellRefund(int invested) {
    final refund = (invested * GameConfig.sellRefundRate).round();
    _gold += refund;
    return refund;
  }

  int earlySendBonus({required double remainingTime, required int waveNumber}) {
    final bonus = (remainingTime * GameConfig.earlySendBonusScale * waveNumber)
        .round();
    _gold += bonus;
    return bonus;
  }
}
