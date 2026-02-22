import 'package:flutter/material.dart';

class ResourceBar extends StatelessWidget {
  const ResourceBar({
    super.key,
    required this.gold,
    required this.lives,
    required this.wave,
    this.message,
  });

  final int gold;
  final int lives;
  final int wave;
  final String? message;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xE60B1120),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          _pill(
            iconAsset: 'assets/ui/hud_lives.png',
            fallbackIcon: Icons.favorite,
            text: '$lives',
          ),
          const SizedBox(width: 10),
          _pill(
            iconAsset: 'assets/ui/hud_gold.png',
            fallbackIcon: Icons.monetization_on,
            text: '$gold',
          ),
          const SizedBox(width: 10),
          _pill(
            iconAsset: 'assets/ui/hud_wave.png',
            fallbackIcon: Icons.waves,
            text: '$wave',
          ),
          const Spacer(),
          if (message != null && message!.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF7C2D12).withValues(alpha: 0.85),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                message!,
                style: const TextStyle(
                  color: Color(0xFFFDE68A),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _pill({
    required String iconAsset,
    required IconData fallbackIcon,
    required String text,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B).withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            iconAsset,
            width: 16,
            height: 16,
            errorBuilder: (context, error, stackTrace) =>
                Icon(fallbackIcon, size: 16, color: Colors.white),
          ),
          const SizedBox(width: 6),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
