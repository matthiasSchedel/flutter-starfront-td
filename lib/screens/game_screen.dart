import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/game_hud_bloc.dart';
import '../bloc/mission_flow_bloc.dart';
import '../bloc/profile_bloc.dart';
import '../config/mission_config.dart';
import '../game/components/tower_component.dart';
import '../game/td_game.dart';
import '../models/mission.dart';
import '../widgets/ability_bar.dart';
import '../widgets/resource_bar.dart';
import '../widgets/tower_info_panel.dart';
import '../widgets/tower_selector.dart';
import '../widgets/wave_indicator.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({
    super.key,
    required this.missionId,
    required this.difficulty,
  });

  final String missionId;
  final Difficulty difficulty;

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late final TdGame _game;
  TowerComponent? _selectedTower;
  String? _selectedTowerId;

  @override
  void initState() {
    super.initState();
    final mission = MissionConfig.missionById(widget.missionId);
    _game = TdGame(mission: mission, difficulty: widget.difficulty)
      ..onHudChanged = (gold, lives, wave) {
        context.read<GameHudBloc>().add(
          GameHudEvent.updated(gold: gold, lives: lives, wave: wave),
        );
        if (mounted) {
          setState(() {});
        }
      }
      ..onTowerSelected = (tower) {
        setState(() => _selectedTower = tower);
      }
      ..onMissionComplete = (victory) {
        context.read<MissionFlowBloc>().add(
          MissionFlowEvent.completed(victory),
        );
        if (victory) {
          context.read<ProfileBloc>().add(
            ProfileEvent.completeMission(
              missionId: widget.missionId,
              stars: _game.latestStars,
              difficulty: widget.difficulty,
              techPointsEarned: _game.latestTechPoints,
            ),
          );
          context.go(
            '/victory?stars=${_game.latestStars}&tech=${_game.latestTechPoints}',
          );
        } else {
          context.go('/defeat');
        }
      };
  }

  @override
  Widget build(BuildContext context) {
    final towers = _game.availableTowers;
    final activeTowerId =
        _selectedTowerId ?? (towers.isNotEmpty ? towers.first.id : null);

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
              child: AbilityBar(
                cooldownFor: _game.abilityCooldown,
                onAbilityTapped: (id) {
                  _game.activateAbility(id);
                  setState(() {});
                },
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              color: const Color(0xCC020617),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: TowerSelector(
                      towers: towers,
                      selectedTowerId: activeTowerId,
                      onSelected: (tower) {
                        setState(() => _selectedTowerId = tower.id);
                        _game.selectTowerDefinition(tower.id);
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TowerInfoPanel(
                      title: _selectedTower == null
                          ? 'Select a tower on the grid'
                          : '${_selectedTower!.definition.name} T${_selectedTower!.currentNode.tier}',
                      upgradeButtons:
                          _selectedTower?.availableUpgrades
                              .map(
                                (node) => FilledButton(
                                  onPressed: () {
                                    _game.upgradeSelectedTower(node.id);
                                    setState(() {});
                                  },
                                  child: Text(
                                    '${node.name} (${node.goldCost})',
                                  ),
                                ),
                              )
                              .toList(growable: false) ??
                          const [],
                      onSell: _selectedTower == null
                          ? null
                          : () {
                              _game.sellSelectedTower();
                              setState(() => _selectedTower = null);
                            },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      WaveIndicator(
                        wave: _game.currentWaveNumberSafe,
                        onSendNextWave: _game.canSendWaveEarly
                            ? () {
                                _game.sendNextWaveEarly();
                                setState(() {});
                              }
                            : null,
                      ),
                      const SizedBox(height: 8),
                      FilledButton(
                        onPressed: () => context.go('/campaign'),
                        child: const Text('Exit'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
