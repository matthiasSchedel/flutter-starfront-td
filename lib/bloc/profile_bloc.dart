import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../config/mission_config.dart';
import '../models/faction.dart';
import '../models/mission.dart';
import '../models/player_profile.dart';
import '../services/save_service.dart';

part 'profile_bloc.freezed.dart';

@freezed
sealed class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.hydrate() = _Hydrate;
  const factory ProfileEvent.selectFaction(Faction faction) = _SelectFaction;
  const factory ProfileEvent.setDifficulty(Difficulty difficulty) =
      _SetDifficulty;
  const factory ProfileEvent.addTechPoints(int amount) = _AddTechPoints;
  const factory ProfileEvent.completeMission({
    required String missionId,
    required int stars,
    required Difficulty difficulty,
    required int techPointsEarned,
  }) = _CompleteMission;
  const factory ProfileEvent.purchaseLabUpgrade({
    required String upgradeId,
    required int cost,
    required int nextTier,
  }) = _PurchaseLabUpgrade;
}

@freezed
abstract class ProfileState with _$ProfileState {
  const factory ProfileState({
    required Faction selectedFaction,
    required Difficulty selectedDifficulty,
    required int techPoints,
    required bool hydrated,
    @Default(<String, MissionProgress>{})
    Map<String, MissionProgress> missionProgress,
    @Default(<String, int>{}) Map<String, int> labUpgrades,
  }) = _ProfileState;

  factory ProfileState.initial() => const ProfileState(
    selectedFaction: Faction.terran,
    selectedDifficulty: Difficulty.normal,
    techPoints: 0,
    hydrated: false,
  );
}

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc({required SaveService saveService})
    : _saveService = saveService,
      super(ProfileState.initial()) {
    on<_Hydrate>(_onHydrate);
    on<_SelectFaction>(_onSelectFaction);
    on<_SetDifficulty>(_onSetDifficulty);
    on<_AddTechPoints>(_onAddTechPoints);
    on<_CompleteMission>(_onCompleteMission);
    on<_PurchaseLabUpgrade>(_onPurchaseLabUpgrade);
  }

  final SaveService _saveService;

  Future<void> _onHydrate(_Hydrate event, Emitter<ProfileState> emit) async {
    final profile = await _saveService.loadProfile();
    emit(
      state.copyWith(
        selectedFaction: profile.selectedFaction,
        selectedDifficulty: profile.selectedDifficulty,
        techPoints: profile.techPoints,
        missionProgress: profile.missionProgress,
        labUpgrades: profile.labUpgrades,
        hydrated: true,
      ),
    );
  }

  Future<void> _onSelectFaction(
    _SelectFaction event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(selectedFaction: event.faction));
    await _save();
  }

  Future<void> _onSetDifficulty(
    _SetDifficulty event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(selectedDifficulty: event.difficulty));
    await _save();
  }

  Future<void> _onAddTechPoints(
    _AddTechPoints event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(techPoints: state.techPoints + event.amount));
    await _save();
  }

  Future<void> _onCompleteMission(
    _CompleteMission event,
    Emitter<ProfileState> emit,
  ) async {
    final updatedProgress = Map<String, MissionProgress>.from(
      state.missionProgress,
    );
    final key = event.missionId;
    final existing =
        updatedProgress[key] ??
        const MissionProgress(unlocked: true, bestStars: 0, bestScore: 0);

    final perDifficulty = Map<String, int>.from(existing.bestStarsPerDifficulty)
      ..[event.difficulty.name] = event.stars;

    updatedProgress[key] = existing.copyWith(
      unlocked: true,
      bestStars: event.stars > existing.bestStars
          ? event.stars
          : existing.bestStars,
      bestStarsPerDifficulty: perDifficulty,
    );

    final faction = key.split('_').first;
    final missions = MissionConfig.missionsForFaction(
      Faction.values.byName(faction),
    );
    final currentIndex = missions.indexWhere((mission) => mission.id == key);
    if (currentIndex >= 0 && currentIndex + 1 < missions.length) {
      final next = missions[currentIndex + 1].id;
      final nextProgress =
          updatedProgress[next] ??
          const MissionProgress(unlocked: false, bestStars: 0, bestScore: 0);
      updatedProgress[next] = nextProgress.copyWith(unlocked: true);
    }

    emit(
      state.copyWith(
        techPoints: state.techPoints + event.techPointsEarned,
        missionProgress: updatedProgress,
      ),
    );
    await _save();
  }

  Future<void> _onPurchaseLabUpgrade(
    _PurchaseLabUpgrade event,
    Emitter<ProfileState> emit,
  ) async {
    if (state.techPoints < event.cost) {
      return;
    }

    final upgrades = Map<String, int>.from(state.labUpgrades)
      ..[event.upgradeId] = event.nextTier;

    emit(
      state.copyWith(
        techPoints: state.techPoints - event.cost,
        labUpgrades: upgrades,
      ),
    );
    await _save();
  }

  Future<void> _save() {
    final profile = PlayerProfile(
      techPoints: state.techPoints,
      selectedFaction: state.selectedFaction,
      selectedDifficulty: state.selectedDifficulty,
      missionProgress: state.missionProgress,
      labUpgrades: state.labUpgrades,
      towerBranchChoices: const {},
    );
    return _saveService.saveProfile(profile);
  }
}
