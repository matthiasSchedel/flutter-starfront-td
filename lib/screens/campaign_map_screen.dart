import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CampaignMapScreen extends StatelessWidget {
  const CampaignMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Campaign Map')),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: 10,
        itemBuilder: (context, index) {
          final mission = index + 1;
          return Card(
            child: ListTile(
              leading: const Icon(Icons.route),
              title: Text('Mission $mission'),
              subtitle: const Text('0-3 stars'),
              trailing: const Icon(Icons.play_arrow),
              onTap: () => context.go('/briefing'),
            ),
          );
        },
      ),
    );
  }
}
