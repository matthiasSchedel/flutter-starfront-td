import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/profile_bloc.dart';
import '../config/mission_config.dart';
import '../utils/navigation_utils.dart';
import '../widgets/star_rating.dart';

class CampaignMapScreen extends StatelessWidget {
  const CampaignMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, profileState) {
        final missions = MissionConfig.missionsForFaction(
          profileState.selectedFaction,
        );

        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              onPressed: () => popOrGo(context, '/factions'),
              icon: const Icon(Icons.arrow_back),
            ),
            title: const Text('Campaign Map'),
            actions: [
              IconButton(
                onPressed: () => context.push('/lab'),
                icon: const Icon(Icons.upgrade),
              ),
              IconButton(
                onPressed: () => context.push('/codex'),
                icon: const Icon(Icons.menu_book),
              ),
              IconButton(
                onPressed: () => context.go('/'),
                icon: const Icon(Icons.home),
              ),
            ],
          ),
          body: ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: missions.length,
            itemBuilder: (context, index) {
              final mission = missions[index];
              final progress = profileState.missionProgress[mission.id];
              final unlocked = index == 0 || (progress?.unlocked ?? false);
              final stars = progress?.bestStars ?? 0;

              return Card(
                child: ListTile(
                  leading: const Icon(Icons.route),
                  title: Text(mission.name),
                  subtitle: Row(
                    children: [
                      StarRating(stars: stars),
                      const SizedBox(width: 8),
                      Text(unlocked ? 'Unlocked' : 'Locked'),
                    ],
                  ),
                  trailing: const Icon(Icons.play_arrow),
                  enabled: unlocked,
                  onTap: unlocked
                      ? () => context.push(
                          '/briefing?mission=${mission.id}&difficulty=${profileState.selectedDifficulty.name}',
                        )
                      : null,
                ),
              );
            },
          ),
        );
      },
    );
  }
}
