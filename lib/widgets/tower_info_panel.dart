import 'package:flutter/material.dart';

class TowerInfoPanel extends StatelessWidget {
  const TowerInfoPanel({
    super.key,
    this.title = 'Tap a tower to inspect',
    this.onSell,
    this.upgradeButtons = const <Widget>[],
  });

  final String title;
  final VoidCallback? onSell;
  final List<Widget> upgradeButtons;

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const ValueKey('tower_info_panel'),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: const Color(0xFF111827),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(color: Colors.white)),
            const SizedBox(height: 8),
            Wrap(spacing: 8, runSpacing: 8, children: upgradeButtons),
            const SizedBox(height: 8),
            if (onSell != null)
              OutlinedButton.icon(
                onPressed: onSell,
                icon: const Icon(Icons.sell),
                label: const Text('Sell (70%)'),
              ),
          ],
        ),
      ),
    );
  }
}
