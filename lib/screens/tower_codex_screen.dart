import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../config/faction_config.dart';
import '../models/faction.dart';
import '../models/tower.dart';
import '../utils/navigation_utils.dart';

class TowerCodexScreen extends StatelessWidget {
  const TowerCodexScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final towers = Faction.values
        .expand<TowerDefinition>(
          (faction) =>
              FactionConfig.towersByFaction[faction] ??
              const <TowerDefinition>[],
        )
        .toList(growable: false);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => popOrGo(context, '/'),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text('Tower Codex'),
        actions: [
          IconButton(
            onPressed: () => context.go('/'),
            icon: const Icon(Icons.home),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final useGrid = constraints.maxWidth >= 1000;
          return AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: useGrid
                ? GridView.builder(
                    key: const ValueKey('codex_grid'),
                    padding: const EdgeInsets.all(16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 1.7,
                        ),
                    itemCount: towers.length,
                    itemBuilder: (context, index) {
                      final tower = towers[index];
                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                tower.name,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(height: 8),
                              Text('Base cost: ${tower.baseCost}'),
                              const SizedBox(height: 4),
                              Text('Faction: ${tower.faction.displayName}'),
                            ],
                          ),
                        ),
                      );
                    },
                  )
                : ListView.builder(
                    key: const ValueKey('codex_list'),
                    itemCount: towers.length,
                    itemBuilder: (context, index) {
                      final tower = towers[index];
                      return ListTile(
                        title: Text(tower.name),
                        subtitle: Text(
                          'Base cost: ${tower.baseCost} · ${tower.faction.displayName}',
                        ),
                      );
                    },
                  ),
          );
        },
      ),
    );
  }
}
