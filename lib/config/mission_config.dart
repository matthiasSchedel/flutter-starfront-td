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
}
