import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../config/mission_config.dart';

class MissionBriefingScreen extends StatelessWidget {
  const MissionBriefingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mission = MissionConfig.phaseOneMission;

    return Scaffold(
      appBar: AppBar(title: Text(mission.name)),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CircleAvatar(radius: 30, child: Icon(Icons.shield)),
            const SizedBox(height: 16),
            Text(mission.briefingText),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => context.go('/game'),
              child: const Text('Deploy'),
            ),
          ],
        ),
      ),
    );
  }
}
