import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:starfront_td/game/rendering/sprite_registry.dart';
import 'package:starfront_td/models/faction.dart';
import 'package:starfront_td/models/tower.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('sprite registry typed lookups resolve expected paths', () async {
    final registry = SpriteRegistry();
    await registry.loadManifest();

    expect(registry.towerBaseAssetPath('terran_gatling'), isNotNull);
    expect(
      registry.enemyAssetPath(faction: Faction.terran, enemyId: 'grunt'),
      isNotNull,
    );
    expect(
      registry.projectileAssetPath(ProjectileFamily.rocket),
      'assets/sprites/projectile_rocket.png',
    );
    expect(registry.effectAssetPath('explosion'), isNotNull);
  });

  test('sprite registry returns null for missing keys', () async {
    final registry = SpriteRegistry();
    await registry.loadManifest();

    expect(registry.towerBaseAssetPath('unknown_tower'), isNull);
    expect(
      registry.enemyAssetPath(faction: Faction.terran, enemyId: 'unknown'),
      isNull,
    );
  });

  test('required gameplay assets are present on disk', () async {
    final registry = SpriteRegistry();
    await registry.loadManifest();

    for (final assetPath in registry.requiredGameplayAssetPaths()) {
      expect(
        File(assetPath).existsSync(),
        isTrue,
        reason: 'Missing asset: $assetPath',
      );
    }
  });
}
