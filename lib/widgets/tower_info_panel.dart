import 'package:flutter/material.dart';

class TowerInfoPanel extends StatelessWidget {
  const TowerInfoPanel({super.key, this.title = 'Tap a tower to inspect'});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: const Color(0xFF111827),
      ),
      child: Text(title, style: const TextStyle(color: Colors.white)),
    );
  }
}
