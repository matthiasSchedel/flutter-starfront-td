import 'package:flame/components.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:starfront_td/config/mission_config.dart';
import 'package:starfront_td/models/mission.dart';
import 'package:starfront_td/utils/grid_utils.dart';

void main() {
  test('grid conversion round trip', () {
    final mission = MissionConfig.phaseOneMission;
    final geo = GridUtils.computeGeometry(
      viewport: Vector2(1024, 768),
      mission: mission,
    );

    final world = GridUtils.toWorld(
      coord: const GridCoord(col: 2, row: 3),
      tileSize: geo.tileSize,
      offset: geo.gridOffset,
    );

    final grid = GridUtils.toGrid(
      point: world,
      mission: mission,
      tileSize: geo.tileSize,
      offset: geo.gridOffset,
    );

    expect(grid?.col, 2);
    expect(grid?.row, 3);
  });
}
