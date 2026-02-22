import 'package:freezed_annotation/freezed_annotation.dart';

part 'upgrade_node.freezed.dart';
part 'upgrade_node.g.dart';

@freezed
abstract class UpgradeNode with _$UpgradeNode {
  const factory UpgradeNode({
    required String id,
    required String name,
    required String description,
    required int tier,
    required int goldCost,
    @Default(<String, double>{}) Map<String, double> statModifiers,
    String? specialMechanic,
    @Default(<String>[]) List<String> childNodeIds,
    String? parentNodeId,
    String? spriteKey,
  }) = _UpgradeNode;

  factory UpgradeNode.fromJson(Map<String, Object?> json) =>
      _$UpgradeNodeFromJson(json);
}
