import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class EffectComponent extends CircleComponent {
  EffectComponent({required Vector2 center})
    : super(
        radius: 4,
        position: center,
        anchor: Anchor.center,
        paint: Paint()..color = const Color(0xFFFFFFFF),
      );

  double _lifetime = 0.2;

  @override
  void update(double dt) {
    super.update(dt);
    _lifetime -= dt;
    radius += 20 * dt;
    paint.color = paint.color.withValues(alpha: (_lifetime / 0.2).clamp(0, 1));
    if (_lifetime <= 0) {
      removeFromParent();
    }
  }
}
