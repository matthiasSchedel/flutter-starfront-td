import 'dart:async';

import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';

import '../config/faction_config.dart';
import '../config/mission_config.dart';
import '../models/enemy.dart';
import '../models/mission.dart';
import '../models/tower.dart';
import '../models/wave.dart';
import '../services/analytics_service.dart';
import '../services/audio_service.dart';
import '../utils/grid_utils.dart';
import 'components/damage_number_component.dart';
import 'components/effect_component.dart';
import 'components/enemy_component.dart';
import 'components/grid_component.dart';
import 'components/path_component.dart';
import 'components/projectile_component.dart';
import 'components/tower_component.dart';
import 'managers/enemy_manager.dart';
import 'managers/tower_manager.dart';
import 'rendering/sprite_registry.dart';
import 'systems/ability_system.dart';
import 'systems/economy_system.dart';
import 'systems/object_pool.dart';
import 'systems/pathfinding_system.dart';
import 'systems/targeting_system.dart';
import 'systems/wave_system.dart';

class _DelayedOrbitalStrike {
  _DelayedOrbitalStrike({required this.position, required this.delay});

  final Vector2 position;
  double delay;
}

class _SlowField {
  _SlowField({
    required this.position,
    required this.radius,
    required this.remaining,
  });

  final Vector2 position;
  final double radius;
  double remaining;
}

enum PlacementValidationResult { valid, onPath, occupied, outsideGrid }

class TdGame extends FlameGame with TapCallbacks {
  TdGame({
    Mission? mission,
    Difficulty? difficulty,
    AudioService? audioService,
    AnalyticsService? analyticsService,
  }) : audioService = audioService ?? AudioService(),
       analyticsService = analyticsService ?? AnalyticsService(),
       mission = mission ?? MissionConfig.phaseOneMission,
       difficulty = difficulty ?? Difficulty.normal;

  final Mission mission;
  final Difficulty difficulty;
  final AudioService audioService;
  final AnalyticsService analyticsService;

  late final SpriteRegistry spriteRegistry;
  late final GridComponent gridComponent;
  late final PathComponent pathComponent;
  late final EconomySystem economySystem;
  late final AbilitySystem abilitySystem;
  late final TargetingSystem targetingSystem;
  late final PathfindingSystem pathfindingSystem;
  late final WaveSystem waveSystem;
  late final EnemyManager enemyManager;
  late final TowerManager towerManager;
  late final ObjectPool<EffectComponent> _effectPool;
  late final ObjectPool<DamageNumberComponent> _damageNumberPool;

  int lives = 20;
  int waveNumber = 1;
  final Set<int> _bossWavesSpawned = <int>{};
  bool _missionEnded = false;
  String? _pendingAbilityId;
  final List<_DelayedOrbitalStrike> _orbitalStrikes = <_DelayedOrbitalStrike>[];
  final List<_SlowField> _slowFields = <_SlowField>[];
  int latestStars = 0;
  int latestTechPoints = 0;

  String? _selectedTowerId;
  TowerComponent? _selectedTower;

  void Function(int gold, int lives, int wave, String? message)? onHudChanged;
  void Function(bool victory)? onMissionComplete;
  void Function(TowerComponent?)? onTowerSelected;

  List<TowerDefinition> get availableTowers =>
      FactionConfig.towersByFaction[mission.playerFaction] ?? const [];

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    images.prefix = '';

    spriteRegistry = SpriteRegistry();
    await spriteRegistry.loadManifest();

    economySystem = EconomySystem(startingGold: mission.startingGold);
    abilitySystem = AbilitySystem();
    targetingSystem = const TargetingSystem();
    pathfindingSystem = const PathfindingSystem();
    enemyManager = EnemyManager();
    towerManager = TowerManager(economySystem: economySystem);
    _effectPool = ObjectPool<EffectComponent>(factory: EffectComponent.new);
    _damageNumberPool = ObjectPool<DamageNumberComponent>(
      factory: () => DamageNumberComponent(damage: 0, origin: Vector2.zero()),
    );
    _effectPool.prewarm(30);
    _damageNumberPool.prewarm(50);

    final geometry = GridUtils.computeGeometry(
      viewport: size,
      mission: mission,
    );
    gridComponent = GridComponent(
      mission: mission,
      tileSize: geometry.tileSize,
      gridOffset: geometry.gridOffset,
    );

    pathComponent = PathComponent(
      mission: mission,
      tileSize: geometry.tileSize,
      gridOffset: geometry.gridOffset,
    );

    add(gridComponent);
    add(pathComponent);

    waveSystem = WaveSystem(
      waves: mission.waves,
      spawnEnemy: _spawnEnemy,
      onWaveComplete: (wave) {
        economySystem.addGold(wave.baseReward.round());
      },
    );

    _selectedTowerId = availableTowers.isNotEmpty
        ? availableTowers.first.id
        : null;
    waveSystem.start();
    unawaited(audioService.playMusic('mission_loop'));
    unawaited(
      analyticsService.trackEvent(
        'mission_started',
        params: {
          'mission_id': mission.id,
          'difficulty': difficulty.name,
          'faction': mission.playerFaction.name,
        },
      ),
    );
    _emitHud();
  }

  @override
  void onGameResize(Vector2 size) {
    super.onGameResize(size);
    if (!isLoaded) {
      return;
    }
    final geometry = GridUtils.computeGeometry(
      viewport: size,
      mission: mission,
    );
    gridComponent.resizeTo(mission: mission, geometry: geometry);
    pathComponent.tileSize = geometry.tileSize;
    pathComponent.gridOffset = geometry.gridOffset;
  }

  void selectTowerDefinition(String towerId) {
    _selectedTowerId = towerId;
  }

  bool upgradeSelectedTower(String nodeId) {
    final selected = _selectedTower;
    if (selected == null) {
      return false;
    }
    final upgraded = towerManager.upgradeTower(selected, nodeId);
    if (upgraded) {
      unawaited(audioService.playSfx('tower_upgrade'));
      onTowerSelected?.call(selected);
      _emitHud();
    }
    return upgraded;
  }

  bool get canSendWaveEarly => isLoaded && waveSystem.canSendEarly;

  double get nextWaveCountdown => isLoaded ? waveSystem.nextWaveCountdown : 0;

  int get currentWaveNumberSafe => isLoaded ? waveSystem.currentWaveNumber : 1;

  int sendNextWaveEarly() {
    if (!isLoaded) {
      return 0;
    }
    final remaining = waveSystem.sendNextWaveEarly();
    if (remaining <= 0) {
      return 0;
    }
    final bonus = economySystem.earlySendBonus(
      remainingTime: remaining,
      waveNumber: waveSystem.currentWaveNumber,
    );
    unawaited(audioService.playSfx('wave_early_send'));
    unawaited(
      analyticsService.trackEvent(
        'wave_early_sent',
        params: {
          'mission_id': mission.id,
          'wave': waveSystem.currentWaveNumber,
          'remaining_time': remaining,
          'bonus': bonus,
        },
      ),
    );
    _emitHud();
    return bonus;
  }

  bool activateAbility(String abilityId) {
    if (!isLoaded) {
      return false;
    }
    if (!abilitySystem.canUse(abilityId)) {
      return false;
    }

    if (abilityId == 'emp_burst') {
      if (!abilitySystem.trigger('emp_burst', 90)) {
        return false;
      }
      for (final enemy in enemyManager.enemies) {
        enemy.applyStun(2);
      }
      unawaited(audioService.playSfx('ability_emp_burst'));
      unawaited(
        analyticsService.trackEvent(
          'ability_used',
          params: {
            'mission_id': mission.id,
            'ability_id': abilityId,
            'targeted': false,
          },
        ),
      );
      return true;
    }

    _pendingAbilityId = abilityId;
    return true;
  }

  int? sellSelectedTower() {
    final selected = _selectedTower;
    if (selected == null) {
      return null;
    }
    final refund = towerManager.sellTower(selected);
    if (refund != null) {
      unawaited(audioService.playSfx('tower_sell'));
      _selectedTower = null;
      onTowerSelected?.call(null);
      _emitHud();
    }
    return refund;
  }

  double abilityCooldown(String abilityId) {
    if (!isLoaded) {
      return 0;
    }
    return abilitySystem.cooldownRemaining(abilityId);
  }

  PlacementValidationResult validatePlacement(GridCoord coord) {
    if (gridComponent.isPath(coord)) {
      return PlacementValidationResult.onPath;
    }
    if (towerManager.isOccupied(coord)) {
      return PlacementValidationResult.occupied;
    }
    return PlacementValidationResult.valid;
  }

  void _spawnEnemy(WaveGroup group, int waveNumber) {
    final def = _enemyDefinitionFor(group.type, waveNumber);
    final path = pathfindingSystem.worldPathForMission(
      mission,
      group.pathIndex,
      gridComponent.tileSize,
      gridComponent.gridOffset,
    );

    _spawnEnemyInstance(definition: def, path: path);
    this.waveNumber = waveNumber;
    _maybeSpawnBossForWave(waveNumber: waveNumber, path: path);
    _emitHud();
  }

  EnemyDefinition _enemyDefinitionFor(EnemyType type, int waveNumber) {
    final difficultyModifier = mission.difficulties[difficulty]!;
    final hpScale =
        (1 + ((waveNumber - 1) * 0.15)) * difficultyModifier.enemyHpMultiplier;
    final speedScale = difficultyModifier.enemySpeedMultiplier;
    return switch (type) {
      EnemyType.grunt => EnemyDefinition(
        id: 'grunt',
        type: EnemyType.grunt,
        hp: 50 * hpScale,
        speed: 1.8 * speedScale,
        armor: 0,
        resistanceType: ResistanceType.physical,
        goldReward: 5,
      ),
      EnemyType.runner => EnemyDefinition(
        id: 'runner',
        type: EnemyType.runner,
        hp: 30 * hpScale,
        speed: 2.7 * speedScale,
        armor: 0,
        resistanceType: ResistanceType.physical,
        goldReward: 6,
      ),
      EnemyType.tank => EnemyDefinition(
        id: 'tank',
        type: EnemyType.tank,
        hp: 160 * hpScale,
        speed: 1.2 * speedScale,
        armor: 3,
        resistanceType: ResistanceType.physical,
        goldReward: 12,
      ),
      EnemyType.shielded => EnemyDefinition(
        id: 'shielded',
        type: EnemyType.shielded,
        hp: 90 * hpScale,
        speed: 1.8 * speedScale,
        armor: 1,
        resistanceType: ResistanceType.energy,
        goldReward: 9,
        shield: 25,
      ),
      EnemyType.healer => EnemyDefinition(
        id: 'healer',
        type: EnemyType.healer,
        hp: 70 * hpScale,
        speed: 1.5 * speedScale,
        armor: 0,
        resistanceType: ResistanceType.biological,
        goldReward: 10,
        healingPerSecond: 4,
      ),
      EnemyType.boss => EnemyDefinition(
        id: 'boss',
        type: EnemyType.boss,
        hp: 1000 * hpScale,
        speed: 0.8 * speedScale,
        armor: 4,
        resistanceType: ResistanceType.physical,
        goldReward: 40,
      ),
    };
  }

  void _spawnEnemyInstance({
    required EnemyDefinition definition,
    required List<Vector2> path,
  }) {
    final enemyAsset = spriteRegistry.enemyAssetPath(
      faction: mission.enemyFaction,
      enemyId: definition.id,
    );
    late EnemyComponent enemy;
    enemy = EnemyComponent(
      definition: definition,
      path: path,
      spriteAssetPath: enemyAsset,
      enemyProvider: () => enemyManager.enemies,
      radius: gridComponent.tileSize * 0.22,
      onReachEnd: () {
        lives -= 1;
        _emitHud();
        if (lives <= 0 && !_missionEnded) {
          _finishMission(victory: false);
        }
      },
      onDeath: () {
        economySystem.addGold(definition.goldReward);
        _spawnEffect(enemy.position.clone(), definition.type);
        _emitHud();
      },
      onDamage: (amount, position) {
        _spawnDamageNumber(amount, position);
      },
    );

    enemyManager.add(enemy, this);
  }

  void _maybeSpawnBossForWave({
    required int waveNumber,
    required List<Vector2> path,
  }) {
    if (waveNumber % 5 != 0 || _bossWavesSpawned.contains(waveNumber)) {
      return;
    }
    _bossWavesSpawned.add(waveNumber);
    _spawnEnemyInstance(
      definition: _enemyDefinitionFor(EnemyType.boss, waveNumber),
      path: path,
    );
  }

  void _spawnEffect(Vector2 at, EnemyType type) {
    final effect = _effectPool.acquire();
    effect.onFinished = (component) => _effectPool.release(component);
    final effectAsset = type == EnemyType.shielded
        ? spriteRegistry.effectAssetPath('shield')
        : spriteRegistry.effectAssetPath('explosion');
    effect.activate(at, color: _effectColor(type), assetPath: effectAsset);
    add(effect);
  }

  void _spawnDamageNumber(double amount, Vector2 at) {
    final number = _damageNumberPool.acquire();
    number.onFinished = (component) => _damageNumberPool.release(component);
    number.activate(damage: amount, origin: at);
    add(number);
  }

  Color _effectColor(EnemyType type) {
    return switch (type) {
      EnemyType.runner => const Color(0xFFFFA500),
      EnemyType.tank => const Color(0xFFFFC107),
      EnemyType.shielded => const Color(0xFF60A5FA),
      EnemyType.healer => const Color(0xFF34D399),
      EnemyType.boss => const Color(0xFFEF4444),
      _ => const Color(0xFFFFFFFF),
    };
  }

  @override
  void update(double dt) {
    super.update(dt);
    waveSystem.update(dt);
    _updateOrbitalStrikes(dt);
    _updateSlowFields(dt);
    enemyManager.cleanup();
    towerManager.tickTowers(
      enemies: enemyManager.enemies,
      targetingSystem: targetingSystem,
    );
    abilitySystem.update(dt);

    if (waveSystem.finished &&
        !enemyManager.hasAliveEnemies &&
        !_missionEnded) {
      _finishMission(victory: true);
    }
  }

  void spawnProjectile(ProjectileComponent projectile) {
    add(projectile);
  }

  @override
  void onTapDown(TapDownEvent event) {
    super.onTapDown(event);

    final gridCoord = GridUtils.toGrid(
      point: event.canvasPosition,
      mission: mission,
      tileSize: gridComponent.tileSize,
      offset: gridComponent.gridOffset,
    );

    if (gridCoord == null) {
      return;
    }

    if (_pendingAbilityId != null &&
        _resolvePendingAbility(gridCoord, event.canvasPosition)) {
      _pendingAbilityId = null;
      _emitHud();
      return;
    }

    final placement = validatePlacement(gridCoord);
    if (placement == PlacementValidationResult.onPath) {
      _emitTransientHudMessage('Cannot build on lane');
      return;
    }

    final existing = towerManager.towerAt(gridCoord);
    if (existing != null) {
      _selectedTower = existing;
      onTowerSelected?.call(_selectedTower);
      _emitTransientHudMessage('Tile occupied');
      return;
    }

    final selectedId = _selectedTowerId;
    if (selectedId == null) {
      return;
    }

    final tower = FactionConfig.towerById(selectedId);
    final towerSprite = spriteRegistry.towerBaseAssetPath(tower.id);
    final projectileSprite = spriteRegistry.projectileAssetPath(
      tower.projectileFamily,
    );
    final center = GridUtils.toWorld(
      coord: gridCoord,
      tileSize: gridComponent.tileSize,
      offset: gridComponent.gridOffset,
    );

    final placed = towerManager.placeTower(
      definition: tower,
      position: center,
      parent: this,
      gridCoord: gridCoord,
      tileSize: gridComponent.tileSize,
      spriteAssetPath: towerSprite,
      projectileSpriteAssetPath: projectileSprite,
      onFire: spawnProjectile,
    );

    if (placed) {
      unawaited(audioService.playSfx('tower_place'));
      _selectedTower = towerManager.towerAt(gridCoord);
      onTowerSelected?.call(_selectedTower);
      _emitHud();
    } else {
      _emitTransientHudMessage('Not enough gold');
    }
  }

  void _emitTransientHudMessage(String message) {
    _emitHud(message: message);
    unawaited(
      Future<void>.delayed(const Duration(milliseconds: 1200), () {
        if (_missionEnded || isRemoved) {
          return;
        }
        _emitHud();
      }),
    );
  }

  void _emitHud({String? message}) {
    onHudChanged?.call(
      economySystem.gold,
      lives,
      waveSystem.currentWaveNumber,
      message,
    );
  }

  bool _resolvePendingAbility(GridCoord gridCoord, Vector2 canvasPosition) {
    final abilityId = _pendingAbilityId;
    if (abilityId == null) {
      return false;
    }

    switch (abilityId) {
      case 'orbital_strike':
        if (!abilitySystem.trigger('orbital_strike', 45)) {
          return false;
        }
        _orbitalStrikes.add(
          _DelayedOrbitalStrike(position: canvasPosition.clone(), delay: 1),
        );
        unawaited(audioService.playSfx('ability_orbital_strike'));
        unawaited(
          analyticsService.trackEvent(
            'ability_used',
            params: {
              'mission_id': mission.id,
              'ability_id': abilityId,
              'targeted': true,
            },
          ),
        );
        return true;
      case 'slow_field':
        if (!abilitySystem.trigger('slow_field', 30)) {
          return false;
        }
        _slowFields.add(
          _SlowField(
            position: canvasPosition.clone(),
            radius: 90,
            remaining: 5,
          ),
        );
        unawaited(audioService.playSfx('ability_slow_field'));
        unawaited(
          analyticsService.trackEvent(
            'ability_used',
            params: {
              'mission_id': mission.id,
              'ability_id': abilityId,
              'targeted': true,
            },
          ),
        );
        return true;
      case 'repair_drone':
        final tower = towerManager.towerAt(gridCoord);
        if (tower == null) {
          return false;
        }
        if (!abilitySystem.trigger('repair_drone', 60)) {
          return false;
        }
        final refund = towerManager.sellTower(tower) ?? 0;
        economySystem.addGold(tower.totalInvestedGold - refund);
        _selectedTower = null;
        onTowerSelected?.call(null);
        unawaited(audioService.playSfx('ability_repair_drone'));
        unawaited(
          analyticsService.trackEvent(
            'ability_used',
            params: {
              'mission_id': mission.id,
              'ability_id': abilityId,
              'targeted': true,
            },
          ),
        );
        return true;
      default:
        return false;
    }
  }

  void _updateOrbitalStrikes(double dt) {
    final strikes = List<_DelayedOrbitalStrike>.from(_orbitalStrikes);
    for (final strike in strikes) {
      strike.delay -= dt;
      if (strike.delay > 0) {
        continue;
      }
      for (final enemy in enemyManager.enemies) {
        if (!enemy.isAlive || enemy.isRemoved) {
          continue;
        }
        if (enemy.position.distanceTo(strike.position) <= 100) {
          enemy.applyDamage(180, damageType: 'physical');
        }
      }
      _spawnEffect(strike.position, EnemyType.boss);
      _orbitalStrikes.remove(strike);
    }
  }

  void _updateSlowFields(double dt) {
    final active = List<_SlowField>.from(_slowFields);
    for (final field in active) {
      field.remaining -= dt;
      if (field.remaining <= 0) {
        _slowFields.remove(field);
        continue;
      }
      for (final enemy in enemyManager.enemies) {
        if (!enemy.isAlive || enemy.isRemoved) {
          continue;
        }
        if (enemy.position.distanceTo(field.position) <= field.radius) {
          enemy.applySlow(multiplier: 0.5, duration: 0.2);
        }
      }
    }
  }

  void _finishMission({required bool victory}) {
    _missionEnded = true;
    if (victory) {
      final livesLost = mission.startingLives - lives;
      final stars = livesLost == 0 ? 3 : (livesLost <= 10 ? 2 : 1);
      final difficultyModifier = mission.difficulties[difficulty]!;
      latestStars = stars;
      latestTechPoints = (stars * 10 * difficultyModifier.techPointMultiplier)
          .round();
    } else {
      latestStars = 0;
      latestTechPoints = 0;
    }
    unawaited(audioService.stopMusic());
    unawaited(
      analyticsService.trackEvent(
        'mission_finished',
        params: {
          'mission_id': mission.id,
          'difficulty': difficulty.name,
          'victory': victory,
          'stars': latestStars,
          'tech_points': latestTechPoints,
        },
      ),
    );
    onMissionComplete?.call(victory);
  }
}
