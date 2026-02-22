import 'package:flutter/material.dart';

class AbilityBar extends StatelessWidget {
  const AbilityBar({super.key, required this.onAbilityTapped});

  final void Function(String abilityId) onAbilityTapped;

  @override
  Widget build(BuildContext context) {
    const abilities = [
      'orbital_strike',
      'slow_field',
      'repair_drone',
      'emp_burst',
    ];
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final ability in abilities)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: IconButton.filled(
              onPressed: () => onAbilityTapped(ability),
              icon: const Icon(Icons.bolt),
            ),
          ),
      ],
    );
  }
}
