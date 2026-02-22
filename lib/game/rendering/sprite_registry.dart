import 'dart:convert';

import 'package:flutter/services.dart';

import '../../models/faction.dart';
import '../../models/tower.dart';
import 'placeholder_sprites.dart';

class SpriteRegistry {
  SpriteRegistry();

  final Map<String, String> _assetMap = <String, String>{};

  Future<void> loadManifest() async {
    try {
      final raw = await rootBundle.loadString(
        'assets/sprites/sprite_manifest.json',
      );
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        for (final MapEntry<String, dynamic> entry in decoded.entries) {
          if (entry.value is String) {
            _assetMap[entry.key] = entry.value as String;
          }
        }
      }
    } catch (_) {
      _assetMap.clear();
    }
  }

  String towerAssetKey(String towerId, int tier, String? branch) {
    final suffix = branch ?? 'base';
    return 'tower:$towerId:t$tier:$suffix';
  }

  String enemyAssetKey(String enemyId, Faction faction) =>
      'enemy:${faction.name}:$enemyId';

  String projectileAssetKey(String projectileType) =>
      'projectile:$projectileType';

  String effectAssetKey(String effectType) => 'effect:$effectType';

  String abilityIconAssetPath(String abilityId) =>
      'assets/ui/ability_$abilityId.png';

  String commanderPortraitAssetPath(Faction faction) =>
      'assets/ui/commander_${faction.name}.png';

  String? resolveAssetPath(String key) => _assetMap[key];

  String? towerBaseAssetPath(String towerId) {
    return resolveAssetPath('tower:$towerId:t0:base');
  }

  String? enemyAssetPath({required Faction faction, required String enemyId}) {
    return resolveAssetPath(enemyAssetKey(enemyId, faction));
  }

  String? projectileAssetPath(ProjectileFamily family) {
    final key = switch (family) {
      ProjectileFamily.bullet || ProjectileFamily.bioUnit => 'bullet',
      ProjectileFamily.rocket => 'rocket',
      ProjectileFamily.beam || ProjectileFamily.aoePulse => 'beam',
      ProjectileFamily.chain => 'chain',
    };
    return resolveAssetPath(projectileAssetKey(key));
  }

  String? effectAssetPath(String effectType) {
    return resolveAssetPath(effectAssetKey(effectType));
  }

  Iterable<String> requiredGameplayAssetPaths() sync* {
    const requiredKeys = <String>[
      'projectile:bullet',
      'projectile:rocket',
      'projectile:beam',
      'projectile:chain',
      'effect:explosion',
      'effect:shield',
      'enemy:terran:grunt',
      'enemy:terran:runner',
      'enemy:terran:tank',
      'enemy:terran:shielded',
      'enemy:terran:healer',
      'enemy:terran:boss',
    ];

    for (final key in requiredKeys) {
      final path = resolveAssetPath(key);
      if (path != null) {
        yield path;
      }
    }
  }

  Color placeholderTowerColor(Faction faction) {
    switch (faction) {
      case Faction.terran:
        return const Color(0xFF4682B4);
      case Faction.synthari:
        return const Color(0xFF9B59B6);
      case Faction.xenos:
        return const Color(0xFF2ECC71);
    }
  }

  PlaceholderSpriteSpec placeholderForEnemy(Faction faction, bool isBoss) {
    return PlaceholderSpriteSpec(
      color: isBoss ? const Color(0xFF8B0000) : const Color(0xFFD64545),
      shape: faction == Faction.synthari
          ? PlaceholderShape.hexagon
          : PlaceholderShape.circle,
      label: isBoss ? 'B' : null,
    );
  }
}
