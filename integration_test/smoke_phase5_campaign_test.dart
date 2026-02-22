import 'package:flutter_test/flutter_test.dart';
import 'package:starfront_td/config/mission_config.dart';
import 'package:starfront_td/models/faction.dart';

void main() {
  test('campaign has 30 generated missions (10 per faction)', () {
    expect(MissionConfig.allMissions.length, 30);
    for (final faction in Faction.values) {
      expect(MissionConfig.missionsForFaction(faction).length, 10);
    }
  });
}
