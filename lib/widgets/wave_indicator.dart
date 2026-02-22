import 'package:flutter/material.dart';

class WaveIndicator extends StatelessWidget {
  const WaveIndicator({super.key, required this.wave, this.onSendNextWave});

  final int wave;
  final VoidCallback? onSendNextWave;

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: onSendNextWave,
      icon: const Icon(Icons.send),
      label: Text(onSendNextWave == null ? 'Wave $wave' : 'Send Wave $wave'),
    );
  }
}
