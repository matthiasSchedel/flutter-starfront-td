import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import '../../models/mission.dart';
import '../../utils/grid_utils.dart';

class PathComponent extends PositionComponent {
  PathComponent({
    required this.mission,
    required this.tileSize,
    required this.gridOffset,
  });

  Mission mission;
  double tileSize;
  Vector2 gridOffset;

  final Paint _pathPaint = Paint()
    ..color = const Color(0xFF94A3B8).withValues(alpha: 0.35)
    ..style = PaintingStyle.stroke
    ..strokeWidth = 4;
  final Paint _innerPathPaint = Paint()
    ..color = const Color(0xFF1E293B).withValues(alpha: 0.55)
    ..style = PaintingStyle.stroke
    ..strokeWidth = 2;

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    for (final path in mission.paths) {
      if (path.length < 2) {
        continue;
      }
      final p = Path();
      final start = GridUtils.toWorld(
        coord: path.first,
        tileSize: tileSize,
        offset: gridOffset,
      );
      p.moveTo(start.x, start.y);
      for (final coord in path.skip(1)) {
        final point = GridUtils.toWorld(
          coord: coord,
          tileSize: tileSize,
          offset: gridOffset,
        );
        p.lineTo(point.x, point.y);
      }
      canvas.drawPath(p, _pathPaint);
      canvas.drawPath(p, _innerPathPaint);
    }
  }
}
