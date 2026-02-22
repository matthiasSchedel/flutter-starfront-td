import 'package:flame/components.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:starfront_td/config/mission_config.dart';
import 'package:starfront_td/game/components/grid_component.dart';
import 'package:starfront_td/models/mission.dart';

void main() {
  test('path tiles are not buildable', () {
    final mission = MissionConfig.phaseOneMission;
    final grid = GridComponent(
      mission: mission,
      tileSize: 32,
      gridOffset: Vector2.zero(),
    );
    final pathTile = mission.paths.first.first;

    expect(grid.isPath(pathTile), isTrue);
    expect(grid.isBuildable(pathTile), isFalse);
  });

  test('non-path tiles are buildable', () {
    final mission = MissionConfig.phaseOneMission;
    final grid = GridComponent(
      mission: mission,
      tileSize: 32,
      gridOffset: Vector2.zero(),
    );

    final candidate = GridCoord(col: 1, row: 1);
    expect(grid.isPath(candidate), isFalse);
    expect(grid.isBuildable(candidate), isTrue);
  });
}
