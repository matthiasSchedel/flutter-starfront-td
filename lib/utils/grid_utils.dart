import 'dart:math';

import 'package:flame/components.dart';

import '../config/game_config.dart';
import '../models/mission.dart';

class GridGeometry {
  GridGeometry({required this.tileSize, required this.gridOffset});

  final double tileSize;
  final Vector2 gridOffset;
}

class GridUtils {
  const GridUtils._();

  static GridGeometry computeGeometry({
    required Vector2 viewport,
    required Mission mission,
  }) {
    final maxTileWidth = viewport.x / mission.gridCols;
    final maxTileHeight =
        (viewport.y - GameConfig.hudHeight - GameConfig.bottomBarHeight) /
        mission.gridRows;
    final tileSize = min(maxTileWidth, maxTileHeight);
    final gridOffset = Vector2(
      (viewport.x - tileSize * mission.gridCols) / 2,
      GameConfig.hudHeight +
          ((viewport.y - GameConfig.hudHeight - GameConfig.bottomBarHeight) -
                  tileSize * mission.gridRows) /
              2,
    );

    return GridGeometry(tileSize: tileSize, gridOffset: gridOffset);
  }

  static Vector2 toWorld({
    required GridCoord coord,
    required double tileSize,
    required Vector2 offset,
  }) {
    return Vector2(
      offset.x + ((coord.col + 0.5) * tileSize),
      offset.y + ((coord.row + 0.5) * tileSize),
    );
  }

  static GridCoord? toGrid({
    required Vector2 point,
    required Mission mission,
    required double tileSize,
    required Vector2 offset,
  }) {
    final localX = point.x - offset.x;
    final localY = point.y - offset.y;
    if (localX < 0 || localY < 0) {
      return null;
    }
    final col = (localX / tileSize).floor();
    final row = (localY / tileSize).floor();
    if (col < 0 ||
        col >= mission.gridCols ||
        row < 0 ||
        row >= mission.gridRows) {
      return null;
    }
    return GridCoord(col: col, row: row);
  }
}
