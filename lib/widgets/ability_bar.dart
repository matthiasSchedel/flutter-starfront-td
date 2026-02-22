import 'package:flutter/material.dart';

class AbilityBar extends StatelessWidget {
  const AbilityBar({
    super.key,
    required this.onAbilityTapped,
    required this.cooldownFor,
  });

  final void Function(String abilityId) onAbilityTapped;
  final double Function(String abilityId) cooldownFor;

  @override
  Widget build(BuildContext context) {
    const abilities = [
      ('orbital_strike', 'Orbital'),
      ('slow_field', 'Slow'),
      ('repair_drone', 'Repair'),
      ('emp_burst', 'EMP'),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final (id, label) in abilities)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: FilledButton(
                onPressed: cooldownFor(id) > 0
                    ? null
                    : () => onAbilityTapped(id),
                child: Text(
                  cooldownFor(id) > 0
                      ? '$label ${cooldownFor(id).toStringAsFixed(0)}s'
                      : label,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
