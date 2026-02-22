import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/game_hud_bloc.dart';
import '../bloc/mission_flow_bloc.dart';
import '../game/td_game.dart';
import '../widgets/ability_bar.dart';
import '../widgets/resource_bar.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late final TdGame _game;

  @override
  void initState() {
    super.initState();
    _game = TdGame()
      ..onHudChanged = (gold, lives, wave) {
        context.read<GameHudBloc>().add(
          GameHudEvent.updated(gold: gold, lives: lives, wave: wave),
        );
      }
      ..onMissionComplete = (victory) {
        context.read<MissionFlowBloc>().add(
          MissionFlowEvent.completed(victory),
        );
        context.go(victory ? '/victory' : '/defeat');
      };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          GameWidget(game: _game),
          Align(
            alignment: Alignment.topCenter,
            child: BlocBuilder<GameHudBloc, GameHudState>(
              builder: (context, state) {
                return ResourceBar(
                  gold: state.gold,
                  lives: state.lives,
                  wave: state.wave,
                );
              },
            ),
          ),
          Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: const EdgeInsets.only(top: 72, right: 12),
              child: AbilityBar(onAbilityTapped: (_) {}),
            ),
          ),
          Positioned(
            right: 16,
            bottom: 16,
            child: FilledButton(
              onPressed: () => context.go('/campaign'),
              child: const Text('Exit'),
            ),
          ),
        ],
      ),
    );
  }
}
