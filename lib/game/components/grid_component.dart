import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import '../../models/mission.dart';
import '../../utils/grid_utils.dart';

class GridComponent extends PositionComponent {
  GridComponent({
    required this.mission,
    required this.tileSize,
    required this.gridOffset,
  });

  Mission mission;
  double tileSize;
  Vector2 gridOffset;

  final Paint _groundPaint = Paint()..color = const Color(0xFF0B1220);
  final Paint _buildableAccentPaint = Paint()
    ..color = const Color(0xFF1E293B).withValues(alpha: 0.55);
  final Paint _pathPaint = Paint()..color = const Color(0xFF334155);
  final Paint _pathBorderPaint = Paint()
    ..color = const Color(0xFF64748B).withValues(alpha: 0.7)
    ..style = PaintingStyle.stroke
    ..strokeWidth = 2;
  final Paint _linePaint = Paint()
    ..color = const Color(0xFF334155).withValues(alpha: 0.5)
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1;

  void resizeTo({required Mission mission, required GridGeometry geometry}) {
    this.mission = mission;
    tileSize = geometry.tileSize;
    gridOffset = geometry.gridOffset;
  }

  bool isBuildable(GridCoord coord) {
    return !isPath(coord);
  }

  bool isDecorativeBuildZone(GridCoord coord) {
    final buildable = mission.buildableZones.expand((zone) => zone);
    return buildable.any(
      (cell) => cell.col == coord.col && cell.row == coord.row,
    );
  }

  bool isPath(GridCoord coord) {
    final pathCells = mission.paths.expand((path) => path);
    return pathCells.any(
      (cell) => cell.col == coord.col && cell.row == coord.row,
    );
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    final size = tileSize;

    for (var row = 0; row < mission.gridRows; row++) {
      for (var col = 0; col < mission.gridCols; col++) {
        final rect = Rect.fromLTWH(
          gridOffset.x + col * size,
          gridOffset.y + row * size,
          size,
          size,
        );
        final coord = GridCoord(col: col, row: row);
        final isPathTile = isPath(coord);
        canvas.drawRect(rect, _groundPaint);
        if (isPathTile) {
          canvas.drawRect(rect, _pathPaint);
          canvas.drawRect(rect.deflate(2), _pathBorderPaint);
        } else if (isDecorativeBuildZone(coord)) {
          canvas.drawRect(rect.deflate(3), _buildableAccentPaint);
        }
        canvas.drawRect(rect, _linePaint);
      }
    }
  }
}
