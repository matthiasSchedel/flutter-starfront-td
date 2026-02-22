import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class EffectComponent extends CircleComponent {
  EffectComponent({Vector2? center, this.onFinished})
    : _lifetime = 0.2,
      super(
        radius: 4,
        position: center?.clone() ?? Vector2.zero(),
        anchor: Anchor.center,
        paint: Paint()..color = const Color(0xFFFFFFFF),
      );

  void Function(EffectComponent effect)? onFinished;
  double _lifetime;

  void activate(Vector2 center, {Color color = const Color(0xFFFFFFFF)}) {
    position = center.clone();
    radius = 4;
    _lifetime = 0.2;
    paint.color = color;
  }

  @override
  void update(double dt) {
    super.update(dt);
    _lifetime -= dt;
    radius += 20 * dt;
    paint.color = paint.color.withValues(alpha: (_lifetime / 0.2).clamp(0, 1));
    if (_lifetime <= 0) {
      removeFromParent();
      onFinished?.call(this);
    }
  }
}
