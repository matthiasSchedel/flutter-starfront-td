import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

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
