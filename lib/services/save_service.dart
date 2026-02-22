import 'dart:convert';

import 'package:hive_flutter/hive_flutter.dart';

import '../models/faction.dart';
import '../models/player_profile.dart';

class SaveService {
  SaveService();

  static const _boxName = 'player_profile';
  static const _profileKey = 'profile';

  Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox<String>(_boxName);
  }

  Future<PlayerProfile> loadProfile() async {
    final box = Hive.box<String>(_boxName);
    final encoded = box.get(_profileKey);
    if (encoded == null) {
      return const PlayerProfile(
        techPoints: 0,
        selectedFaction: Faction.terran,
      );
    }

    return PlayerProfile.fromJson(jsonDecode(encoded) as Map<String, Object?>);
  }

  Future<void> saveProfile(PlayerProfile profile) async {
    final box = Hive.box<String>(_boxName);
    await box.put(_profileKey, jsonEncode(profile.toJson()));
  }
}
