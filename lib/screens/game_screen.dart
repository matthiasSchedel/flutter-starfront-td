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
import '../utils/navigation_utils.dart';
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
    this.preset,
  });

  final String missionId;
  final Difficulty difficulty;
  final String? preset;

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with WidgetsBindingObserver {
  late final TdGame _game;
  TowerComponent? _selectedTower;
  String? _selectedTowerId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    final baseMission = MissionConfig.missionById(widget.missionId);
    final mission = widget.preset == 'placement'
        ? MissionConfig.placementTestPreset(baseMission: baseMission)
        : baseMission;
    _game = TdGame(mission: mission, difficulty: widget.difficulty)
      ..onHudChanged = (gold, lives, wave, message) {
        context.read<GameHudBloc>().add(
          GameHudEvent.updated(
            gold: gold,
            lives: lives,
            wave: wave,
            message: message,
          ),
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
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeMetrics() {
    if (!mounted) {
      return;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isPhoneLayout = size.shortestSide < 700;

    return Scaffold(
      body: Stack(
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: GameWidget(key: ValueKey(isPhoneLayout), game: _game),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: BlocBuilder<GameHudBloc, GameHudState>(
              builder: (context, state) {
                return ResourceBar(
                  gold: state.gold,
                  lives: state.lives,
                  wave: state.wave,
                  message: state.message,
                );
              },
            ),
          ),
          Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: EdgeInsets.only(
                top: isPhoneLayout ? 68 : 72,
                right: isPhoneLayout ? 8 : 12,
              ),
              child: SizedBox(
                width: isPhoneLayout ? 260 : null,
                child: AbilityBar(
                  cooldownFor: _game.abilityCooldown,
                  onAbilityTapped: (id) {
                    _game.activateAbility(id);
                    setState(() {});
                  },
                ),
              ),
            ),
          ),
          if (isPhoneLayout)
            _buildPhoneBottomOverlay(context)
          else
            _buildTabletBottomPanel(context),
          if (isPhoneLayout && _selectedTower != null) _buildPhoneTowerSheet(),
        ],
      ),
    );
  }

  Widget _buildTabletBottomPanel(BuildContext context) {
    final towers = _game.availableTowers;
    final activeTowerId =
        _selectedTowerId ?? (towers.isNotEmpty ? towers.first.id : null);

    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        key: const ValueKey('tablet_bottom_panel'),
        width: double.infinity,
        color: const Color(0xCC020617),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: SafeArea(
          top: false,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 104, maxHeight: 132),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: TowerSelector(
                    towers: towers,
                    selectedTowerId: activeTowerId,
                    thumbnailFor: (tower) => _game.isLoaded
                        ? _game.spriteRegistry.towerBaseAssetPath(tower.id)
                        : null,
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
                                child: Text('${node.name} (${node.goldCost})'),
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
                _buildRightButtons(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPhoneBottomOverlay(BuildContext context) {
    final towers = _game.availableTowers;
    final activeTowerId =
        _selectedTowerId ?? (towers.isNotEmpty ? towers.first.id : null);

    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        key: const ValueKey('phone_bottom_overlay'),
        color: const Color(0xDD020617),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Row(
          children: [
            Expanded(
              child: TowerSelector(
                towers: towers,
                selectedTowerId: activeTowerId,
                thumbnailFor: (tower) => _game.isLoaded
                    ? _game.spriteRegistry.towerBaseAssetPath(tower.id)
                    : null,
                onSelected: (tower) {
                  setState(() => _selectedTowerId = tower.id);
                  _game.selectTowerDefinition(tower.id);
                },
              ),
            ),
            const SizedBox(width: 6),
            _buildRightButtons(context),
          ],
        ),
      ),
    );
  }

  Widget _buildPhoneTowerSheet() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: AnimatedSlide(
        duration: const Duration(milliseconds: 200),
        offset: _selectedTower == null ? const Offset(0, 1) : Offset.zero,
        child: Container(
          key: const ValueKey('phone_tower_sheet'),
          margin: const EdgeInsets.only(bottom: 92),
          padding: const EdgeInsets.all(10),
          color: const Color(0xEE111827),
          child: TowerInfoPanel(
            title:
                '${_selectedTower!.definition.name} T${_selectedTower!.currentNode.tier}',
            upgradeButtons:
                _selectedTower?.availableUpgrades
                    .map(
                      (node) => FilledButton(
                        onPressed: () {
                          _game.upgradeSelectedTower(node.id);
                          setState(() {});
                        },
                        child: Text('${node.name} (${node.goldCost})'),
                      ),
                    )
                    .toList(growable: false) ??
                const [],
            onSell: () {
              _game.sellSelectedTower();
              setState(() => _selectedTower = null);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildRightButtons(BuildContext context) {
    return Column(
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
          onPressed: () => popOrGo(context, '/campaign'),
          child: const Text('Exit'),
        ),
      ],
    );
  }
}
