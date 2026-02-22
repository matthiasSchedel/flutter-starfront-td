import 'package:freezed_annotation/freezed_annotation.dart';

part 'upgrade_lab_config.freezed.dart';
part 'upgrade_lab_config.g.dart';

@freezed
abstract class LabUpgrade with _$LabUpgrade {
  const factory LabUpgrade({
    required String id,
    required String category,
    required String name,
    required List<int> costs,
    required List<double> values,
  }) = _LabUpgrade;

  factory LabUpgrade.fromJson(Map<String, Object?> json) =>
      _$LabUpgradeFromJson(json);
}

class UpgradeLabConfig {
  const UpgradeLabConfig._();

  static const List<LabUpgrade> upgrades = [
    LabUpgrade(
      id: 'firepower',
      category: 'Firepower',
      name: 'Tower Damage',
      costs: [30, 60, 90, 130, 180],
      values: [0.05, 0.1, 0.15, 0.2, 0.25],
    ),
    LabUpgrade(
      id: 'fortification',
      category: 'Fortification',
      name: 'Starting Lives',
      costs: [40, 90, 160],
      values: [2, 5, 10],
    ),
    LabUpgrade(
      id: 'economy',
      category: 'Economy',
      name: 'Gold Per Kill',
      costs: [25, 50, 80, 120, 170],
      values: [0.05, 0.1, 0.15, 0.2, 0.25],
    ),
    LabUpgrade(
      id: 'engineering',
      category: 'Engineering',
      name: 'Build Cost Reduction',
      costs: [60, 120, 200],
      values: [0.05, 0.1, 0.15],
    ),
    LabUpgrade(
      id: 'tactics',
      category: 'Tactics',
      name: 'Ability Cooldown',
      costs: [70, 140, 230],
      values: [0.1, 0.15, 0.2],
    ),
  ];
}
