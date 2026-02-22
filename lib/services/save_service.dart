import 'dart:convert';
import 'dart:io';

import 'package:hive_flutter/hive_flutter.dart';

import '../models/faction.dart';
import '../models/player_profile.dart';

class SaveService {
  SaveService();

  static const _boxName = 'player_profile';
  static const _profileKey = 'profile';
  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) {
      return;
    }
    try {
      await Hive.initFlutter();
    } catch (_) {
      final dir = await Directory.systemTemp.createTemp('starfront_td_hive_');
      Hive.init(dir.path);
    }
    if (!Hive.isBoxOpen(_boxName)) {
      await Hive.openBox<String>(_boxName);
    }
    _initialized = true;
  }

  Future<PlayerProfile> loadProfile() async {
    if (!_initialized) {
      await init();
    }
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
    if (!_initialized) {
      await init();
    }
    final box = Hive.box<String>(_boxName);
    await box.put(_profileKey, jsonEncode(profile.toJson()));
  }
}
