import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'game_hud_bloc.freezed.dart';

@freezed
sealed class GameHudEvent with _$GameHudEvent {
  const factory GameHudEvent.updated({
    required int gold,
    required int lives,
    required int wave,
    String? message,
  }) = _Updated;
}

@freezed
abstract class GameHudState with _$GameHudState {
  const factory GameHudState({
    required int gold,
    required int lives,
    required int wave,
    String? message,
  }) = _GameHudState;

  factory GameHudState.initial() =>
      const GameHudState(gold: 200, lives: 20, wave: 1, message: null);
}

class GameHudBloc extends Bloc<GameHudEvent, GameHudState> {
  GameHudBloc() : super(GameHudState.initial()) {
    on<_Updated>((event, emit) {
      emit(
        state.copyWith(
          gold: event.gold,
          lives: event.lives,
          wave: event.wave,
          message: event.message,
        ),
      );
    });
  }
}
