import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../utils/navigation_utils.dart';

class DefeatScreen extends StatelessWidget {
  const DefeatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => popOrGo(context, '/campaign'),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text('Defeat'),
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
            const Text('Defeat', style: TextStyle(fontSize: 40)),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () => context.go('/campaign'),
              child: const Text('Retry Later'),
            ),
          ],
        ),
      ),
    );
  }
}
