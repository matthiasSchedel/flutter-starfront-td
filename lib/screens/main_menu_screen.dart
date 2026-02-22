import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../config/feature_flags.dart';
import '../config/mission_config.dart';
import '../models/faction.dart';
import '../utils/faction_visuals.dart';

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isCompact = size.width < 800;

    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF020617),
                  Color(0xFF0F172A),
                  Color(0xFF1E293B),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          Positioned(
            right: -size.width * 0.12,
            bottom: -30,
            top: 0,
            child: IgnorePointer(
              child: Opacity(
                opacity: 0.26,
                child: Image.asset(
                  commanderAssetForFaction(Faction.terran),
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          Positioned(
            left: -120,
            top: -160,
            child: Container(
              width: 360,
              height: 360,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [Color(0x6638BDF8), Color(0x002BA2D6)],
                ),
              ),
            ),
          ),
          Center(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isCompact ? 20 : 48,
                vertical: 30,
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 880),
                child: Card(
                  color: const Color(0xBA0B1224),
                  elevation: 20,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                    side: const BorderSide(color: Color(0xFF1E293B)),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(isCompact ? 20 : 28),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Starfront TD',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 42,
                            height: 1.1,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Hold the lanes, branch your tech tree, and survive escalation.',
                          style: TextStyle(
                            color: Color(0xFFCBD5E1),
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: Faction.values
                              .map(
                                (faction) => _FactionTag(
                                  faction: faction,
                                  label: faction.displayName,
                                ),
                              )
                              .toList(growable: false),
                        ),
                        const SizedBox(height: 24),
                        Row(
                          children: [
                            FilledButton.icon(
                              style: FilledButton.styleFrom(
                                minimumSize: const Size(220, 60),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 28,
                                  vertical: 20,
                                ),
                              ),
                              onPressed: () => context.push('/factions'),
                              icon: const Icon(Icons.rocket_launch, size: 28),
                              label: const Text('Campaign'),
                            ),
                            const SizedBox(width: 12),
                            OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 16,
                                ),
                              ),
                              onPressed: () => context.push('/codex'),
                              icon: const Icon(Icons.menu_book),
                              label: const Text('Tower Codex'),
                            ),
                            if (FeatureFlags.debugTestScenario) ...[
                              const SizedBox(width: 12),
                              Tooltip(
                                message: 'Launch placement test scenario',
                                child: IconButton.filledTonal(
                                  key: const ValueKey(
                                    'main_menu_debug_test_button',
                                  ),
                                  onPressed: () => context.push(
                                    '/game?mission=${MissionConfig.phaseOneMission.id}&difficulty=normal&preset=placement',
                                  ),
                                  icon: const Icon(Icons.bug_report),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FactionTag extends StatelessWidget {
  const _FactionTag({required this.faction, required this.label});

  final Faction faction;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: accentColorForFaction(faction).withValues(alpha: 0.18),
        border: Border.all(color: accentColorForFaction(faction)),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: Image.asset(
              commanderAssetForFaction(faction),
              width: 22,
              height: 22,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Icon(
                Icons.shield,
                color: accentColorForFaction(faction),
                size: 18,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
