import 'dart:async';

import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class EffectComponent extends CircleComponent {
  EffectComponent({Vector2? center, this.onFinished})
    : _lifetime = 0.28,
      super(
        radius: 4,
        position: center?.clone() ?? Vector2.zero(),
        anchor: Anchor.center,
        paint: Paint()..color = const Color(0xFFFFFFFF),
      );

  void Function(EffectComponent effect)? onFinished;
  double _lifetime;
  String? _assetPath;
  Sprite? _sprite;

  void activate(
    Vector2 center, {
    Color color = const Color(0xFFFFFFFF),
    String? assetPath,
  }) {
    position = center.clone();
    radius = 6;
    _lifetime = 0.28;
    paint.color = color;
    if (_assetPath != assetPath) {
      _assetPath = assetPath;
      _sprite = null;
      unawaited(_loadSprite());
    }
  }

  Future<void> _loadSprite() async {
    final path = _assetPath;
    if (path == null) {
      return;
    }
    try {
      _sprite = await Sprite.load(path);
    } catch (_) {
      _sprite = null;
    }
  }

  @override
  void update(double dt) {
    super.update(dt);
    _lifetime -= dt;
    radius += 28 * dt;
    paint.color = paint.color.withValues(alpha: (_lifetime / 0.28).clamp(0, 1));
    if (_lifetime <= 0) {
      removeFromParent();
      onFinished?.call(this);
    }
  }

  @override
  void render(Canvas canvas) {
    final sprite = _sprite;
    if (sprite != null) {
      final size = Vector2.all(radius * 2.6);
      sprite.render(
        canvas,
        position: Vector2(-size.x / 2, -size.y / 2),
        size: size,
        overridePaint: Paint()..color = paint.color,
      );
      return;
    }
    super.render(canvas);
  }
}
