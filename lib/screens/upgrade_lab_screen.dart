import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/profile_bloc.dart';
import '../config/upgrade_lab_config.dart';

class UpgradeLabScreen extends StatelessWidget {
  const UpgradeLabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, profile) {
        return Scaffold(
          appBar: AppBar(title: const Text('Upgrade Lab')),
          body: ListView(
            children: [
              ListTile(
                title: const Text('Tech Points'),
                trailing: Text(profile.techPoints.toString()),
              ),
              for (final upgrade in UpgradeLabConfig.upgrades)
                Card(
                  child: ListTile(
                    title: Text(upgrade.name),
                    subtitle: Text('Tier costs: ${upgrade.costs.join(', ')}'),
                    trailing: FilledButton(
                      onPressed: () {
                        final currentTier =
                            profile.labUpgrades[upgrade.id] ?? 0;
                        if (currentTier >= upgrade.costs.length) {
                          return;
                        }
                        final cost = upgrade.costs[currentTier];
                        context.read<ProfileBloc>().add(
                          ProfileEvent.purchaseLabUpgrade(
                            upgradeId: upgrade.id,
                            cost: cost,
                            nextTier: currentTier + 1,
                          ),
                        );
                      },
                      child: Text(
                        'Upgrade ${(profile.labUpgrades[upgrade.id] ?? 0) + 1}',
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
