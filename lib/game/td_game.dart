import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';

import '../config/faction_config.dart';
import '../config/mission_config.dart';
import '../models/enemy.dart';
import '../models/mission.dart';
import '../models/tower.dart';
import '../models/wave.dart';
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

class TdGame extends FlameGame with TapCallbacks {
  TdGame({Mission? mission})
    : mission = mission ?? MissionConfig.phaseOneMission;

  final Mission mission;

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

  String? _selectedTowerId;
  TowerComponent? _selectedTower;

  void Function(int gold, int lives, int wave)? onHudChanged;
  void Function(bool victory)? onMissionComplete;
  void Function(TowerComponent?)? onTowerSelected;

  List<TowerDefinition> get availableTowers =>
      FactionConfig.towersByFaction[mission.playerFaction] ?? const [];

  @override
  Future<void> onLoad() async {
    await super.onLoad();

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
      onTowerSelected?.call(selected);
      _emitHud();
    }
    return upgraded;
  }

  int? sellSelectedTower() {
    final selected = _selectedTower;
    if (selected == null) {
      return null;
    }
    final refund = towerManager.sellTower(selected);
    if (refund != null) {
      _selectedTower = null;
      onTowerSelected?.call(null);
      _emitHud();
    }
    return refund;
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
    final hpScale = 1 + ((waveNumber - 1) * 0.15);
    return switch (type) {
      EnemyType.grunt => EnemyDefinition(
        id: 'grunt',
        type: EnemyType.grunt,
        hp: 50 * hpScale,
        speed: 1.8,
        armor: 0,
        resistanceType: ResistanceType.physical,
        goldReward: 5,
      ),
      EnemyType.runner => EnemyDefinition(
        id: 'runner',
        type: EnemyType.runner,
        hp: 30 * hpScale,
        speed: 2.7,
        armor: 0,
        resistanceType: ResistanceType.physical,
        goldReward: 6,
      ),
      EnemyType.tank => EnemyDefinition(
        id: 'tank',
        type: EnemyType.tank,
        hp: 160 * hpScale,
        speed: 1.2,
        armor: 3,
        resistanceType: ResistanceType.physical,
        goldReward: 12,
      ),
      EnemyType.shielded => EnemyDefinition(
        id: 'shielded',
        type: EnemyType.shielded,
        hp: 90 * hpScale,
        speed: 1.8,
        armor: 1,
        resistanceType: ResistanceType.energy,
        goldReward: 9,
        shield: 25,
      ),
      EnemyType.healer => EnemyDefinition(
        id: 'healer',
        type: EnemyType.healer,
        hp: 70 * hpScale,
        speed: 1.5,
        armor: 0,
        resistanceType: ResistanceType.biological,
        goldReward: 10,
        healingPerSecond: 4,
      ),
      EnemyType.boss => EnemyDefinition(
        id: 'boss',
        type: EnemyType.boss,
        hp: 1000 * hpScale,
        speed: 0.8,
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
    late EnemyComponent enemy;
    enemy = EnemyComponent(
      definition: definition,
      path: path,
      enemyProvider: () => enemyManager.enemies,
      radius: gridComponent.tileSize * 0.22,
      onReachEnd: () {
        lives -= 1;
        _emitHud();
        if (lives <= 0) {
          onMissionComplete?.call(false);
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
    effect.activate(at, color: _effectColor(type));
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
    enemyManager.cleanup();
    towerManager.tickTowers(
      enemies: enemyManager.enemies,
      targetingSystem: targetingSystem,
    );
    abilitySystem.update(dt);

    if (waveSystem.finished && !enemyManager.hasAliveEnemies) {
      onMissionComplete?.call(true);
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

    if (gridCoord == null || !gridComponent.isBuildable(gridCoord)) {
      return;
    }

    final existing = towerManager.towerAt(gridCoord);
    if (existing != null) {
      _selectedTower = existing;
      onTowerSelected?.call(_selectedTower);
      return;
    }

    final selectedId = _selectedTowerId;
    if (selectedId == null) {
      return;
    }

    final tower = FactionConfig.towerById(selectedId);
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
      onFire: spawnProjectile,
    );

    if (placed) {
      _selectedTower = towerManager.towerAt(gridCoord);
      onTowerSelected?.call(_selectedTower);
      _emitHud();
    }
  }

  void _emitHud() {
    onHudChanged?.call(economySystem.gold, lives, waveSystem.currentWaveNumber);
  }
}
