import 'package:flutter_test/flutter_test.dart';

import 'package:starfront_td/config/faction_config.dart';
import 'package:starfront_td/models/faction.dart';

void main() {
  test('all six towers exist with full upgrade trees', () {
    final towers = Faction.values
        .expand((faction) => FactionConfig.towersByFaction[faction] ?? const [])
        .toList(growable: false);

    expect(towers.length, 6);

    for (final tower in towers) {
      expect(tower.upgradeNodes.length, 6);
      final tiers = tower.upgradeNodes.map((node) => node.tier).toSet();
      expect(tiers.contains(0), isTrue);
      expect(tiers.contains(1), isTrue);
      expect(tiers.contains(2), isTrue);
      expect(tiers.contains(3), isTrue);
    }
  });
}
