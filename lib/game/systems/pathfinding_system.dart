import 'package:flame/components.dart';

import '../../models/mission.dart';
import '../../utils/pathfinding.dart';

class PathfindingSystem {
  const PathfindingSystem();

  List<Vector2> worldPathForMission(
    Mission mission,
    int pathIndex,
    double tileSize,
    Vector2 offset,
  ) {
    final safeIndex = pathIndex.clamp(0, mission.paths.length - 1);
    return Pathfinding.toWorldPath(mission.paths[safeIndex], tileSize, offset);
  }
}
