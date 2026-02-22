import 'package:flutter/material.dart';

import '../config/upgrade_lab_config.dart';

class UpgradeLabScreen extends StatelessWidget {
  const UpgradeLabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Upgrade Lab')),
      body: ListView(
        children: UpgradeLabConfig.upgrades
            .map(
              (upgrade) => Card(
                child: ListTile(
                  title: Text(upgrade.name),
                  subtitle: Text('Tier costs: ${upgrade.costs.join(', ')}'),
                ),
              ),
            )
            .toList(growable: false),
      ),
    );
  }
}
