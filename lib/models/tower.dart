import 'package:freezed_annotation/freezed_annotation.dart';

import 'faction.dart';
import 'upgrade_node.dart';

part 'tower.freezed.dart';
part 'tower.g.dart';

enum TowerArchetype { fastSingleTarget, slowAoe, support, summon }

enum ProjectileFamily { bullet, rocket, beam, chain, aoePulse, bioUnit }

@freezed
abstract class TowerDefinition with _$TowerDefinition {
  const factory TowerDefinition({
    required String id,
    required Faction faction,
    required String name,
    required TowerArchetype archetype,
    required int baseCost,
    @Default(<String, double>{}) Map<String, double> baseStats,
    required UpgradeNode upgradeRoot,
    @Default(<UpgradeNode>[]) List<UpgradeNode> upgradeNodes,
    required String placeholderColor,
    @Default('nearest') String defaultTargeting,
    @Default(ProjectileFamily.bullet) ProjectileFamily projectileFamily,
  }) = _TowerDefinition;

  factory TowerDefinition.fromJson(Map<String, Object?> json) =>
      _$TowerDefinitionFromJson(json);
}
