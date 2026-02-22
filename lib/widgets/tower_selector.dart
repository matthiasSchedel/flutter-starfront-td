import 'package:flutter/material.dart';

import '../models/tower.dart';

class TowerSelector extends StatelessWidget {
  const TowerSelector({super.key, required this.towers});

  final List<TowerDefinition> towers;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 72,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          final tower = towers[index];
          return Chip(
            label: Text('${tower.name} (${tower.baseCost})'),
            backgroundColor: const Color(0xFF1F2937),
            labelStyle: const TextStyle(color: Colors.white),
          );
        },
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemCount: towers.length,
      ),
    );
  }
}
