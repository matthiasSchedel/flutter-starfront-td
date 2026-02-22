class GameConfig {
  const GameConfig._();

  static const int startingGoldNormal = 200;
  static const int startingLives = 20;
  static const double sellRefundRate = 0.7;
  static const double earlySendBonusScale = 0.5;

  static const double hudHeight = 64;
  static const double bottomBarHeight = 120;

  static const int objectPoolEnemies = 50;
  static const int objectPoolProjectiles = 100;

  static const double tilePadding = 1;
  static const int maxConcurrentWaves = 3;
}
