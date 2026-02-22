import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../models/faction.dart';

part 'profile_bloc.freezed.dart';

@freezed
sealed class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.selectFaction(Faction faction) = _SelectFaction;
  const factory ProfileEvent.addTechPoints(int amount) = _AddTechPoints;
}

@freezed
abstract class ProfileState with _$ProfileState {
  const factory ProfileState({
    required Faction selectedFaction,
    required int techPoints,
  }) = _ProfileState;

  factory ProfileState.initial() =>
      const ProfileState(selectedFaction: Faction.terran, techPoints: 0);
}

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc() : super(ProfileState.initial()) {
    on<_SelectFaction>((event, emit) {
      emit(state.copyWith(selectedFaction: event.faction));
    });

    on<_AddTechPoints>((event, emit) {
      emit(state.copyWith(techPoints: state.techPoints + event.amount));
    });
  }
}
