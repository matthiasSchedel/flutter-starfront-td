import '../models/faction.dart';
import '../models/mission.dart';
import 'generated/mission_generated_data.dart';

class MissionConfig {
  const MissionConfig._();

  static List<Mission> get allMissions => MissionGeneratedData.all;

  static Mission get phaseOneMission => missionById('terran_01');

  static Mission missionById(String id) {
    return allMissions.firstWhere((mission) => mission.id == id);
  }

  static List<Mission> missionsForFaction(Faction faction) {
    return allMissions
        .where((mission) => mission.playerFaction == faction)
        .toList(growable: false);
  }

  static Mission placementTestPreset({required Mission baseMission}) {
    final tunedWaves = baseMission.waves
        .take(3)
        .map(
          (wave) => wave.copyWith(
            groups: wave.groups
                .map(
                  (group) => group.copyWith(
                    count: group.count > 4 ? 4 : group.count,
                    spawnInterval: group.spawnInterval < 0.9
                        ? 0.9
                        : group.spawnInterval,
                  ),
                )
                .toList(growable: false),
            timeBetweenGroups: 2.5,
          ),
        )
        .toList(growable: false);

    return baseMission.copyWith(
      id: '${baseMission.id}_placement',
      name: '${baseMission.name} (Placement Test)',
      briefingText:
          'Debug scenario for placement and menu verification with reduced wave pressure.',
      startingGold: baseMission.startingGold < 900
          ? 900
          : baseMission.startingGold,
      waves: tunedWaves.isEmpty ? baseMission.waves : tunedWaves,
    );
  }
}
