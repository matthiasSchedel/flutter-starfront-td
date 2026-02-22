import 'package:flame/components.dart';

import '../models/mission.dart';
import 'grid_utils.dart';

class Pathfinding {
  const Pathfinding._();

  static List<Vector2> toWorldPath(
    List<GridCoord> path,
    double tileSize,
    Vector2 offset,
  ) {
    return path
        .map(
          (coord) => GridUtils.toWorld(
            coord: coord,
            tileSize: tileSize,
            offset: offset,
          ),
        )
        .toList(growable: false);
  }
}
