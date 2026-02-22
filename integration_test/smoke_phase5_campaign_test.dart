import 'package:flutter_test/flutter_test.dart';
import 'package:starfront_td/config/mission_config.dart';

void main() {
  test('campaign mission baseline exists', () {
    final mission = MissionConfig.phaseOneMission;
    expect(mission.id, isNotEmpty);
    expect(mission.waves.isNotEmpty, isTrue);
  });
}
