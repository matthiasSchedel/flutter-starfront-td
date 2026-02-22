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
             color: Colors.white,
             fontSize: 12,
             fontWeight: FontWeight.bold,
           ),
         ),
       );

  void Function(DamageNumberComponent component)? onFinished;
  double _lifetime;

  void activate({required double damage, required Vector2 origin}) {
    text = damage.toStringAsFixed(damage >= 10 ? 0 : 1);
    position = origin.clone();
    _lifetime = 0.8;
  }

  @override
  void update(double dt) {
    super.update(dt);
    _lifetime -= dt;
    position.y -= 20 * dt;
    final alpha = (_lifetime / 0.8).clamp(0, 1).toDouble();
    textRenderer = TextPaint(
      style: TextStyle(
        color: Colors.white.withValues(alpha: alpha),
        fontSize: 12,
        fontWeight: FontWeight.bold,
      ),
    );

    if (_lifetime <= 0) {
      removeFromParent();
      onFinished?.call(this);
    }
  }
}
