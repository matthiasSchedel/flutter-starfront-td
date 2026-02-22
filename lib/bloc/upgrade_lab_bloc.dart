import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'upgrade_lab_bloc.freezed.dart';

@freezed
sealed class UpgradeLabEvent with _$UpgradeLabEvent {
  const factory UpgradeLabEvent.purchase({
    required String upgradeId,
    required int tier,
  }) = _Purchase;
}

@freezed
abstract class UpgradeLabState with _$UpgradeLabState {
  const factory UpgradeLabState({
    @Default(<String, int>{}) Map<String, int> tiers,
  }) = _UpgradeLabState;

  factory UpgradeLabState.initial() => const UpgradeLabState();
}

class UpgradeLabBloc extends Bloc<UpgradeLabEvent, UpgradeLabState> {
  UpgradeLabBloc() : super(UpgradeLabState.initial()) {
    on<_Purchase>((event, emit) {
      final next = Map<String, int>.from(state.tiers)
        ..[event.upgradeId] = event.tier;
      emit(state.copyWith(tiers: next));
    });
  }
}
