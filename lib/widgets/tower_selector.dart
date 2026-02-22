import 'package:flutter/material.dart';

import '../models/tower.dart';

class TowerSelector extends StatelessWidget {
  const TowerSelector({
    super.key,
    required this.towers,
    required this.onSelected,
    required this.selectedTowerId,
  });

  final List<TowerDefinition> towers;
  final void Function(TowerDefinition tower) onSelected;
  final String? selectedTowerId;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 76,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          final tower = towers[index];
          final selected = tower.id == selectedTowerId;
          return ChoiceChip(
            selected: selected,
            onSelected: (_) => onSelected(tower),
            label: Text('${tower.name} (${tower.baseCost})'),
          );
        },
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemCount: towers.length,
      ),
    );
  }
}
