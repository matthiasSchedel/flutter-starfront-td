import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../utils/navigation_utils.dart';
import '../widgets/star_rating.dart';

class VictoryScreen extends StatelessWidget {
  const VictoryScreen({
    super.key,
    required this.stars,
    required this.techPoints,
  });

  final int stars;
  final int techPoints;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => popOrGo(context, '/campaign'),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text('Victory'),
        actions: [
          IconButton(
            onPressed: () => context.go('/campaign'),
            icon: const Icon(Icons.home),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Victory', style: TextStyle(fontSize: 40)),
            StarRating(stars: stars.clamp(0, 3)),
            const SizedBox(height: 12),
            Text(
              'Tech Points +$techPoints',
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () => context.go('/campaign'),
              child: const Text('Back to Campaign'),
            ),
          ],
        ),
      ),
    );
  }
}
