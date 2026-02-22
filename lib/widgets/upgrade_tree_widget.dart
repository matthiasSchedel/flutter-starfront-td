import 'package:flutter/material.dart';

import '../models/upgrade_node.dart';

class UpgradeTreeWidget extends StatelessWidget {
  const UpgradeTreeWidget({super.key, required this.root});

  final UpgradeNode root;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Text('${root.name} -> ${root.childNodeIds.join(', ')}'),
      ),
    );
  }
}
