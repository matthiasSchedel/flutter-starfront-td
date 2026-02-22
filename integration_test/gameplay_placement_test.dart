import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:starfront_td/config/mission_config.dart';
import 'package:starfront_td/game/td_game.dart';
import 'package:starfront_td/models/mission.dart';
import 'package:starfront_td/utils/grid_utils.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('start mission, place tower, tower begins dealing damage', (
    tester,
  ) async {
    final game = TdGame(
      mission: MissionConfig.phaseOneMission,
      difficulty: Difficulty.normal,
    );
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox.expand(child: GameWidget(game: game)),
        ),
      ),
    );
    await tester.pump(const Duration(seconds: 1));

    final towerDefinition = game.availableTowers.first;
    final gridCoord = const GridCoord(col: 2, row: 5);
    final center = GridUtils.toWorld(
      coord: gridCoord,
      tileSize: game.gridComponent.tileSize,
      offset: game.gridComponent.gridOffset,
    );
    var firedCount = 0;
    final placed = game.towerManager.placeTower(
      definition: towerDefinition,
      position: center,
      parent: game,
      gridCoord: gridCoord,
      tileSize: game.gridComponent.tileSize,
      spriteAssetPath: game.spriteRegistry.towerBaseAssetPath(
        towerDefinition.id,
      ),
      projectileSpriteAssetPath: game.spriteRegistry.projectileAssetPath(
        towerDefinition.projectileFamily,
      ),
      onFire: (projectile) {
        firedCount += 1;
        game.spawnProjectile(projectile);
      },
    );
    expect(placed, isTrue);
    await tester.pump(const Duration(milliseconds: 500));

    await tester.pump(const Duration(seconds: 6));
    expect(firedCount, greaterThan(0));
  });
}
