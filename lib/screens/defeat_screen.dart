import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DefeatScreen extends StatelessWidget {
  const DefeatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
