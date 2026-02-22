import 'package:flutter/material.dart';

enum PlaceholderShape { circle, square, triangle, hexagon }

class PlaceholderSpriteSpec {
  const PlaceholderSpriteSpec({
    required this.color,
    required this.shape,
    this.label,
  });

  final Color color;
  final PlaceholderShape shape;
  final String? label;
}
