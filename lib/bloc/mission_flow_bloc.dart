import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'mission_flow_bloc.freezed.dart';

@freezed
sealed class MissionFlowEvent with _$MissionFlowEvent {
  const factory MissionFlowEvent.completed(bool victory) = _Completed;
}

@freezed
abstract class MissionFlowState with _$MissionFlowState {
  const factory MissionFlowState({
    @Default(false) bool missionFinished,
    @Default(false) bool victory,
  }) = _MissionFlowState;

  factory MissionFlowState.initial() => const MissionFlowState();
}

class MissionFlowBloc extends Bloc<MissionFlowEvent, MissionFlowState> {
  MissionFlowBloc() : super(MissionFlowState.initial()) {
    on<_Completed>((event, emit) {
      emit(state.copyWith(missionFinished: true, victory: event.victory));
    });
  }
}
