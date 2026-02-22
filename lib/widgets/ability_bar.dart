import 'package:flutter/material.dart';

class AbilityBar extends StatelessWidget {
  const AbilityBar({
    super.key,
    required this.onAbilityTapped,
    required this.cooldownFor,
  });

  final void Function(String abilityId) onAbilityTapped;
  final double Function(String abilityId) cooldownFor;

  static const _abilities = [
    ('orbital_strike', 'Orbital'),
    ('slow_field', 'Slow'),
    ('repair_drone', 'Repair'),
    ('emp_burst', 'EMP'),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final (id, label) in _abilities)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: _AbilityButton(
                id: id,
                label: label,
                cooldown: cooldownFor(id),
                onTap: () => onAbilityTapped(id),
              ),
            ),
        ],
      ),
    );
  }
}

class _AbilityButton extends StatelessWidget {
  const _AbilityButton({
    required this.id,
    required this.label,
    required this.cooldown,
    required this.onTap,
  });

  final String id;
  final String label;
  final double cooldown;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final disabled = cooldown > 0;

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: disabled ? null : onTap,
      child: Ink(
        width: 92,
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
        decoration: BoxDecoration(
          color: disabled ? const Color(0x66111827) : const Color(0xCC0F172A),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: disabled ? Colors.white24 : const Color(0xFF38BDF8),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 28,
              height: 28,
              child: Image.asset(
                'assets/ui/ability_$id.png',
                key: Key('ability_icon_$id'),
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) => const Icon(Icons.bolt, size: 18),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              disabled ? '${cooldown.toStringAsFixed(0)}s' : label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: disabled ? const Color(0xFFCBD5E1) : Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
