import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/profile_bloc.dart';
import '../config/mission_config.dart';
import '../models/faction.dart';
import '../models/mission.dart';
import '../utils/faction_visuals.dart';
import '../utils/navigation_utils.dart';

class MissionBriefingScreen extends StatefulWidget {
  const MissionBriefingScreen({
    super.key,
    required this.missionId,
    required this.difficulty,
  });

  final String missionId;
  final Difficulty difficulty;

  @override
  State<MissionBriefingScreen> createState() => _MissionBriefingScreenState();
}

class _MissionBriefingScreenState extends State<MissionBriefingScreen> {
  Timer? _timer;
  int _visibleChars = 0;
  late Difficulty _selectedDifficulty;

  @override
  void initState() {
    super.initState();
    _selectedDifficulty = widget.difficulty;
    final mission = MissionConfig.missionById(widget.missionId);
    _timer = Timer.periodic(const Duration(milliseconds: 25), (_) {
      if (_visibleChars >= mission.briefingText.length) {
        _timer?.cancel();
        return;
      }
      setState(() {
        _visibleChars += 1;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mission = MissionConfig.missionById(widget.missionId);
    final briefing = mission.briefingText;
    final visible = briefing.substring(
      0,
      _visibleChars.clamp(0, briefing.length),
    );
    final accent = accentColorForFaction(mission.playerFaction);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => popOrGo(context, '/campaign'),
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text(mission.name),
        actions: [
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
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: const Color(0xC0111827),
                  border: Border.all(color: accent.withValues(alpha: 0.65)),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: SizedBox(
                        width: 80,
                        height: 80,
                        child: Image.asset(
                          key: const Key('briefing_commander_portrait'),
                          commanderAssetForFaction(mission.playerFaction),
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
                            '${mission.playerFaction.displayName} Command',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Hostile faction: ${mission.enemyFaction.displayName}',
                            style: const TextStyle(color: Color(0xFFCBD5E1)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: const Color(0xAA0F172A),
                  border: Border.all(color: Colors.white24),
                ),
                child: Text(
                  visible,
                  style: const TextStyle(
                    fontSize: 15,
                    color: Color(0xFFF1F5F9),
                    height: 1.45,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  const Text('Difficulty'),
                  const SizedBox(width: 12),
                  DropdownButton<Difficulty>(
                    value: _selectedDifficulty,
                    items: Difficulty.values
                        .map(
                          (d) => DropdownMenuItem(
                            value: d,
                            child: Text(d.name.toUpperCase()),
                          ),
                        )
                        .toList(growable: false),
                    onChanged: (difficulty) {
                      if (difficulty == null) {
                        return;
                      }
                      setState(() {
                        _selectedDifficulty = difficulty;
                      });
                      context.read<ProfileBloc>().add(
                        ProfileEvent.setDifficulty(difficulty),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 14,
                  ),
                ),
                onPressed: () => context.push(
                  '/game?mission=${mission.id}&difficulty=${_selectedDifficulty.name}',
                ),
                icon: const Icon(Icons.play_arrow),
                label: const Text('Deploy'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
