import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'campaign_bloc.freezed.dart';

@freezed
sealed class CampaignEvent with _$CampaignEvent {
  const factory CampaignEvent.selectMission(String missionId) = _SelectMission;
}

@freezed
abstract class CampaignState with _$CampaignState {
  const factory CampaignState({String? selectedMissionId}) = _CampaignState;

  factory CampaignState.initial() => const CampaignState();
}

class CampaignBloc extends Bloc<CampaignEvent, CampaignState> {
  CampaignBloc() : super(CampaignState.initial()) {
    on<_SelectMission>((event, emit) {
      emit(state.copyWith(selectedMissionId: event.missionId));
    });
  }
}
