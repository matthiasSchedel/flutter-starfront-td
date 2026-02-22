import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/profile_bloc.dart';
import '../config/mission_config.dart';
import '../models/mission.dart';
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
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CircleAvatar(radius: 30, child: Icon(Icons.shield)),
            const SizedBox(height: 16),
            Text(visible),
            const SizedBox(height: 24),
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
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => context.push(
                '/game?mission=${mission.id}&difficulty=${_selectedDifficulty.name}',
              ),
              child: const Text('Deploy'),
            ),
          ],
        ),
      ),
    );
  }
}
