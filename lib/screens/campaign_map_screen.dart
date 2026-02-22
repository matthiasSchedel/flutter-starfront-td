import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/profile_bloc.dart';
import '../config/mission_config.dart';
import '../models/faction.dart';
import '../utils/faction_visuals.dart';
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
          body: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF020617), Color(0xFF111827)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: missions.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return _CampaignHeader(profileState: profileState);
                }

                final mission = missions[index - 1];
                final missionNumber = index;
                final progress = profileState.missionProgress[mission.id];
                final unlocked = index == 1 || (progress?.unlocked ?? false);
                final stars = progress?.bestStars ?? 0;

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  color: const Color(0xB30B1224),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(
                      color: unlocked
                          ? accentColorForFaction(
                              profileState.selectedFaction,
                            ).withValues(alpha: 0.35)
                          : Colors.white10,
                    ),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    leading: CircleAvatar(
                      backgroundColor: unlocked
                          ? accentColorForFaction(profileState.selectedFaction)
                          : Colors.white24,
                      child: Text('$missionNumber'),
                    ),
                    title: Text(
                      mission.name,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            StarRating(stars: stars),
                            const SizedBox(width: 10),
                            Text(unlocked ? 'Unlocked' : 'Locked'),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Enemy: ${mission.enemyFaction.displayName}',
                          style: const TextStyle(color: Color(0xFF94A3B8)),
                        ),
                      ],
                    ),
                    trailing: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        width: 46,
                        height: 46,
                        color: const Color(0x40111827),
                        child: unlocked
                            ? Image.asset(
                                commanderAssetForFaction(mission.enemyFaction),
                                fit: BoxFit.cover,
                              )
                            : const Icon(Icons.lock),
                      ),
                    ),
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
          ),
        );
      },
    );
  }
}

class _CampaignHeader extends StatelessWidget {
  const _CampaignHeader({required this.profileState});

  final ProfileState profileState;

  @override
  Widget build(BuildContext context) {
    final accent = accentColorForFaction(profileState.selectedFaction);
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          colors: [accent.withValues(alpha: 0.25), const Color(0xCC111827)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: accent.withValues(alpha: 0.6)),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              width: 72,
              height: 72,
              child: Image.asset(
                key: const Key('campaign_header_commander'),
                commanderAssetForFaction(profileState.selectedFaction),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${profileState.selectedFaction.displayName} Front',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Difficulty: ${profileState.selectedDifficulty.name.toUpperCase()} • Tech: ${profileState.techPoints}',
                  style: const TextStyle(color: Color(0xFFCBD5E1)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
