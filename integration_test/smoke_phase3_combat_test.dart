import 'package:flutter_test/flutter_test.dart';
import 'package:starfront_td/config/faction_config.dart';

void main() {
  test('tower branches include distinct special mechanics', () {
    for (final towers in FactionConfig.towersByFaction.values) {
      for (final tower in towers) {
        final branchMechanics = tower.upgradeNodes
            .where((node) => node.tier == 2)
            .map((node) => node.specialMechanic)
            .whereType<String>()
            .toSet();
        expect(branchMechanics.length, 2);
      }
    }
  });
}
