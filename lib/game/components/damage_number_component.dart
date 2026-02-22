import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class DamageNumberComponent extends TextComponent {
  DamageNumberComponent({
    required double damage,
    required Vector2 origin,
    this.onFinished,
  }) : _lifetime = 0.8,
       super(
         text: damage.toStringAsFixed(damage >= 10 ? 0 : 1),
         position: origin.clone(),
         anchor: Anchor.center,
         textRenderer: TextPaint(
           style: const TextStyle(
             color: Color(0xFFFFF8E1),
             fontSize: 13,
             fontWeight: FontWeight.bold,
             shadows: [
               Shadow(
                 color: Color(0xCC000000),
                 blurRadius: 4,
                 offset: Offset(0, 1),
               ),
             ],
           ),
         ),
       );

  void Function(DamageNumberComponent component)? onFinished;
  double _lifetime;

  void activate({required double damage, required Vector2 origin}) {
    text = damage.toStringAsFixed(damage >= 10 ? 0 : 1);
    position = origin.clone();
    _lifetime = 0.8;
    final accent = damage >= 20
        ? const Color(0xFFF87171)
        : const Color(0xFFFFF8E1);
    textRenderer = TextPaint(
      style: TextStyle(
        color: accent,
        fontSize: damage >= 20 ? 14 : 13,
        fontWeight: FontWeight.w900,
        shadows: const [
          Shadow(color: Color(0xCC000000), blurRadius: 4, offset: Offset(0, 1)),
        ],
      ),
    );
  }

  @override
  void update(double dt) {
    super.update(dt);
    _lifetime -= dt;
    position.y -= 26 * dt;
    final alpha = (_lifetime / 0.8).clamp(0, 1).toDouble();
    textRenderer = TextPaint(
      style: TextStyle(
        color: const Color(0xFFFFF8E1).withValues(alpha: alpha),
        fontSize: 13,
        fontWeight: FontWeight.w800,
        shadows: [
          Shadow(
            color: const Color(0xCC000000).withValues(alpha: alpha),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
    );

    if (_lifetime <= 0) {
      removeFromParent();
      onFinished?.call(this);
    }
  }
}
