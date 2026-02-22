import 'package:flame/components.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:starfront_td/config/mission_config.dart';
import 'package:starfront_td/utils/grid_utils.dart';

void main() {
  test('grid geometry computes for tablet and phone', () {
    final mission = MissionConfig.phaseOneMission;
    final ipad = GridUtils.computeGeometry(
      viewport: Vector2(1366, 1024),
      mission: mission,
    );
    final phone = GridUtils.computeGeometry(
      viewport: Vector2(932, 430),
      mission: mission,
    );

    expect(ipad.tileSize, greaterThan(0));
    expect(phone.tileSize, greaterThan(0));
  });
}
