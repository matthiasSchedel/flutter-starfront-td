import 'package:flutter/material.dart';

class ResourceBar extends StatelessWidget {
  const ResourceBar({
    super.key,
    required this.gold,
    required this.lives,
    required this.wave,
  });

  final int gold;
  final int lives;
  final int wave;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF0F172A),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          _pill('Lives: $lives'),
          const SizedBox(width: 10),
          _pill('Gold: $gold'),
          const SizedBox(width: 10),
          _pill('Wave: $wave'),
        ],
      ),
    );
  }

  Widget _pill(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
