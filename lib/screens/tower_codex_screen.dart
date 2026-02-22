import 'package:flutter/material.dart';

import '../config/faction_config.dart';
import '../models/faction.dart';

class TowerCodexScreen extends StatelessWidget {
  const TowerCodexScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final towers = Faction.values
        .expand((faction) => FactionConfig.towersByFaction[faction] ?? const [])
        .toList(growable: false);

    return Scaffold(
      appBar: AppBar(title: const Text('Tower Codex')),
      body: ListView.builder(
        itemCount: towers.length,
        itemBuilder: (context, index) {
          final tower = towers[index];
          return ListTile(
            title: Text(tower.name),
            subtitle: Text('Base cost: ${tower.baseCost}'),
          );
        },
      ),
    );
  }
}
