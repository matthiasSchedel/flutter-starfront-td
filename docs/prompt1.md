# Codex Prompt: Starfront TD — Sci-Fi/Fantasy Tower Defense in Flutter

## Project Overview

Build **Starfront TD**, a tower defense game for iOS (iPad-focused, iPhone-compatible) using Flutter + Flame engine. Three factions — **Terrans** (human military), **Synthari** (tech aliens, energy/shield-based), and **Xenos** (bio aliens, organic/evolving) — each with unique towers, upgrade trees, and campaign missions. Grid-based tower placement, wave-based enemies with early-send bonus economy, branching tower upgrades, persistent meta-progression, and global special abilities with cooldowns.

**Art direction:** Placeholder colored shapes and sprites initially. Final art will be hand-crafted pixel art (added later). Design all rendering through a sprite/asset abstraction layer so swapping placeholders for real art requires zero game logic changes.

**Target:** App Store release. Landscape only. iPad-first responsive layout that scales down to iPhone.

---

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Framework | Flutter 3.x (latest stable) |
| Game Engine | Flame 1.x |
| State Management | `flame_bloc` for game state, `flutter_bloc` for UI/menus |
| Persistence | `hive` for local save data (fast, no SQL overhead) |
| Audio | `flame_audio` (placeholder hooks, implementation later) |
| Navigation | `go_router` for menu/screen flow |
| Testing | `flame_test` + `flutter_test` |
| Build | `flutter_launcher_icons`, `flutter_native_splash` |

---

## Architecture

### Directory Structure

```
lib/
├── main.dart
├── app.dart                          # MaterialApp + GoRouter setup
├── config/
│   ├── game_config.dart              # Global constants, balance values
│   ├── faction_config.dart           # Per-faction tower/enemy definitions
│   └── mission_config.dart           # Mission definitions, wave data
├── models/
│   ├── faction.dart                  # Enum: terran, synthari, xenos
│   ├── tower.dart                    # Tower base model + upgrade tree
│   ├── enemy.dart                    # Enemy base model + variants
│   ├── wave.dart                     # Wave composition model
│   ├── mission.dart                  # Mission definition model
│   ├── player_profile.dart           # Persistent progression data
│   ├── upgrade_node.dart             # Branching upgrade tree node
│   └── ability.dart                  # Global ability definition
├── game/
│   ├── td_game.dart                  # Main FlameGame subclass
│   ├── components/
│   │   ├── grid_component.dart       # Grid rendering + placement logic
│   │   ├── tower_component.dart      # Base tower component
│   │   ├── enemy_component.dart      # Base enemy component
│   │   ├── projectile_component.dart # Projectile/bullet component
│   │   ├── path_component.dart       # Enemy path visualization
│   │   ├── hud_component.dart        # In-game HUD overlay
│   │   └── effect_component.dart     # Visual effects (explosions, shields, etc.)
│   ├── systems/
│   │   ├── wave_system.dart          # Wave spawning, timing, early-send
│   │   ├── targeting_system.dart     # Tower target acquisition
│   │   ├── combat_system.dart        # Damage calculation, resistances
│   │   ├── economy_system.dart       # Gold/currency management
│   │   ├── ability_system.dart       # Global abilities + cooldowns
│   │   └── pathfinding_system.dart   # Enemy pathfinding on grid
│   ├── managers/
│   │   ├── tower_manager.dart        # Tower placement, selling, upgrading
│   │   └── enemy_manager.dart        # Enemy pool, spawning, lifecycle
│   └── rendering/
│       ├── sprite_registry.dart      # Asset abstraction layer
│       ├── placeholder_sprites.dart  # Generated colored shapes
│       └── animation_controller.dart # Sprite animation handling
├── screens/
│   ├── main_menu_screen.dart
│   ├── faction_select_screen.dart
│   ├── campaign_map_screen.dart      # Linear mission map with stars
│   ├── mission_briefing_screen.dart  # Pre-mission dialog + loadout
│   ├── game_screen.dart              # Wraps FlameGame widget
│   ├── victory_screen.dart           # Post-mission results + rewards
│   ├── upgrade_lab_screen.dart       # Permanent upgrade shop
│   └── tower_codex_screen.dart       # Tower info + upgrade trees
├── widgets/
│   ├── tower_selector.dart           # Bottom bar tower selection
│   ├── tower_info_panel.dart         # Selected tower details
│   ├── wave_indicator.dart           # Wave counter + send button
│   ├── ability_bar.dart              # Ability buttons with cooldowns
│   ├── star_rating.dart              # Mission completion stars
│   ├── upgrade_tree_widget.dart      # Visual branching upgrade tree
│   └── resource_bar.dart             # Gold + meta currency display
├── services/
│   ├── save_service.dart             # Hive-based persistence
│   ├── audio_service.dart            # Audio placeholder hooks
│   └── analytics_service.dart        # Event tracking hooks
└── utils/
    ├── grid_utils.dart               # Grid coordinate math
    ├── pathfinding.dart              # A* implementation
    └── balance_calculator.dart       # Damage/DPS formulas
```

### Core Data Flow

```
User Input (tap grid cell)
  → TowerManager.placeTower()
    → EconomySystem.deductGold()
    → GridComponent.addTower()
    → TowerComponent added to game world

Game Loop (each tick):
  → WaveSystem.update() — spawn enemies per wave schedule
  → EnemyComponent.update() — move along path
  → TargetingSystem.update() — assign targets to towers
  → TowerComponent.update() — fire projectiles at targets
  → CombatSystem.update() — resolve hits, apply damage
  → EconomySystem.update() — award gold for kills
  → AbilitySystem.update() — tick cooldowns

Wave Complete:
  → WaveSystem.checkWaveEnd()
    → Award early-send bonus if applicable
    → Trigger next wave or victory condition
```

---

## Game Design Specification

### Grid System

- Tile-based grid (variable size per mission, typical: 15x9 for iPad landscape)
- Tile types: `buildable`, `path`, `blocked`, `start`, `end`
- Towers occupy 1 tile. Cannot place on path tiles.
- Grid scales responsively: calculate tile size from `min(screenWidth / cols, screenHeight / rows)`
- Touch: tap empty buildable tile → show tower selector. Tap existing tower → show info/upgrade panel.

### Pathfinding

- Enemies follow predefined paths (not dynamic pathfinding around towers since towers don't block paths)
- Paths defined as ordered list of grid coordinates per mission
- Support multiple entry/exit points per mission
- Path segments can merge (multiple spawn points converging)
- Use cubic bezier interpolation between grid centers for smooth movement

### Wave System

```dart
class Wave {
  final int waveNumber;
  final List<WaveGroup> groups;     // Multiple enemy groups per wave
  final double timeBetweenGroups;   // Seconds between groups
  final double baseReward;          // Gold for completing wave
}

class WaveGroup {
  final EnemyType type;
  final int count;
  final double spawnInterval;       // Seconds between each enemy
  final int pathIndex;              // Which path to use (for multi-path maps)
}
```

**Early Send Mechanic:**
- "Send Next Wave" button always visible after first enemy spawns
- Sending early awards bonus gold: `bonusGold = remainingTime * 0.5 * waveNumber`
- Multiple waves can be active simultaneously (overlapping)
- Early send is the core skill-expression mechanic — reward aggressive play

### Economy

**In-Mission Currency (Gold):**
- Starting gold per mission (defined in mission config)
- Gold per enemy kill (varies by enemy type)
- Gold per wave completion
- Early-send bonus gold
- Sell towers for 70% of total invested gold (base + upgrades)
- Gold resets each mission

**Meta Currency (Tech Points):**
- Awarded post-mission based on: stars earned × difficulty multiplier
- Stars: ★ = complete mission, ★★ = lose ≤10 lives, ★★★ = lose 0 lives
- Difficulty multipliers: Normal ×1, Hard ×1.5, Nightmare ×2
- Spent in Upgrade Lab for permanent buffs
- Never lost, accumulates across all missions

### Factions

Each faction has 2 towers (MVP) with plans to expand to 5. All factions share the same core tower archetypes but with faction-specific mechanics and visuals.

#### Terran Towers

**1. Gatling Turret** (Archetype: Fast Single-Target DPS)
- Base: Rapid-fire ballistic rounds, medium range, low per-shot damage, high DPS
- Upgrade Branch A — **Railgun**: Slower fire rate, piercing shots (hits multiple enemies in a line), +range
- Upgrade Branch B — **Minigun**: Even faster fire rate, slight splash, reduced range, spin-up mechanic (DPS increases the longer it fires at same target)

**2. Rocket Battery** (Archetype: Slow AoE)
- Base: Slow rockets with splash damage, medium range
- Upgrade Branch A — **Cluster Missiles**: Rockets split into 3 mini-rockets on impact, wider splash, less per-rocket damage
- Upgrade Branch B — **Siege Cannon**: Single massive shot, huge damage, small splash, can target ground and air, slow reload

#### Synthari Towers

**1. Pulse Spire** (Archetype: Fast Single-Target DPS)
- Base: Energy pulses, medium range, consistent damage
- Upgrade Branch A — **Disruption Beam**: Continuous beam that ramps damage over time on same target, breaks on target switch
- Upgrade Branch B — **Arc Pylon**: Shots chain to 2 nearby enemies (chain lightning), reduced single-target damage

**2. Phase Obelisk** (Archetype: Slow AoE)
- Base: Periodic energy nova centered on tower, damages all enemies in radius
- Upgrade Branch A — **Void Rift**: Creates a persistent damage zone at target location (like a turret-placed DOT field), 5s duration, 10s cooldown
- Upgrade Branch B — **Shield Pylon**: Switches role — instead of damage, generates shield aura that reduces damage taken by nearby towers by 30%, periodic small damage pulse

#### Xenos Towers

**1. Spitter Nest** (Archetype: Fast Single-Target DPS)
- Base: Acid projectiles, medium range, applies DOT (damage over time)
- Upgrade Branch A — **Corrosion Hive**: Stronger DOT, acid pools on ground that slow and damage, reduced direct hit damage
- Upgrade Branch B — **Barb Launcher**: Fast spines, no DOT, but crits for 2× on enemies below 50% HP (execute mechanic)

**2. Spawner Den** (Archetype: Slow AoE — unique)
- Base: Periodically spawns small bio-units that intercept enemies (mini-blockers that deal damage on contact then die)
- Upgrade Branch A — **Swarm Pit**: Spawns more units, faster, weaker individually, overwhelm mechanic
- Upgrade Branch B — **Alpha Den**: Spawns fewer but much stronger units that survive multiple hits and apply slow

### Tower Upgrade Tree Structure

```
Tower Tier 0 (base, placed for gold)
  ├── Tier 1 (stat upgrade, gold)
  │     ├── Branch A Tier 2 (specialization, gold)
  │     │     └── Branch A Tier 3 (mastery, gold)
  │     └── Branch B Tier 2 (specialization, gold)
  │           └── Branch B Tier 3 (mastery, gold)
```

- Tier 0→1: Linear stat boost (more damage, range, or speed). No choice.
- Tier 1→2: Branch choice. Irreversible. Defines tower identity.
- Tier 2→3: Mastery of chosen branch. Significant power spike.
- Costs scale: T1 = 1.5× base, T2 = 2× base, T3 = 3× base

### Upgrade Tree Data Model

```dart
class UpgradeNode {
  final String id;
  final String name;
  final String description;
  final int tier;
  final int goldCost;
  final Map<String, double> statModifiers;    // e.g., {'damage': 1.3, 'range': 1.1}
  final String? specialMechanic;              // e.g., 'piercing', 'chain_lightning'
  final List<String> childNodeIds;            // Branches from this node
  final String? parentNodeId;
  final String? spriteKey;                    // Visual change on upgrade
}

class TowerDefinition {
  final String id;
  final Faction faction;
  final String name;
  final TowerArchetype archetype;
  final int baseCost;
  final Map<String, double> baseStats;        // damage, range, fireRate, splashRadius
  final UpgradeNode upgradeRoot;              // Root of upgrade tree
  final String placeholderColor;              // For placeholder rendering
}
```

### Enemies

**Base enemy properties:** HP, speed, armor (flat damage reduction), resistance type (physical, energy, biological), gold reward.

**Enemy types per faction (enemies you fight, not your faction):**

| Enemy | HP | Speed | Armor | Special |
|-------|-----|-------|-------|---------|
| Grunt | Low | Medium | None | Basic unit |
| Runner | Very Low | Fast | None | Speed demon |
| Tank | High | Slow | High | Damage sponge |
| Shielded | Medium | Medium | None | Shield absorbs first N damage, then normal |
| Healer | Low | Medium | None | Heals nearby enemies |
| Boss | Very High | Slow | Medium | Appears every 5th wave, unique abilities |

- Enemy faction is defined per mission (you fight the other two factions)
- Visual variants per faction but same base stats (Terran grunt = soldier, Synthari grunt = drone, Xenos grunt = zergling-type)

### Special Abilities (Global)

4 abilities, shared across factions (faction-specific abilities added later with heroes):

**1. Orbital Strike**
- Target: Area (player taps location)
- Effect: Massive damage in radius after 1s delay
- Cooldown: 45s
- Visual: Warning circle → explosion

**2. Slow Field**
- Target: Area
- Effect: 50% slow to all enemies in zone for 5s
- Cooldown: 30s
- Visual: Blue/purple energy field

**3. Repair Drone**
- Target: Single tower
- Effect: Instantly refunds tower and lets you replace it (free sell + rebuild)
- Cooldown: 60s
- Use case: Repositioning mistake correction

**4. EMP Burst**
- Target: Global (all enemies on screen)
- Effect: Stuns all enemies for 2s
- Cooldown: 90s
- Visual: Screen-wide pulse wave

### Campaign Structure

**Linear mission map per faction.** Each faction has 10 missions (MVP). Missions unlock sequentially. Each mission shows 0-3 stars earned.

```dart
class Mission {
  final String id;
  final String name;
  final String briefingText;           // Short dialog/flavor text
  final Faction playerFaction;
  final Faction enemyFaction;          // Which enemies appear
  final int gridCols;
  final int gridRows;
  final List<List<GridCoord>> paths;   // Enemy paths
  final List<List<GridCoord>> buildableZones;
  final List<Wave> waves;
  final int startingGold;
  final int startingLives;             // Usually 20
  final Map<Difficulty, DifficultyModifier> difficulties;
}

class DifficultyModifier {
  final double enemyHpMultiplier;      // 1.0 / 1.4 / 2.0
  final double enemySpeedMultiplier;   // 1.0 / 1.1 / 1.2
  final double goldMultiplier;         // 1.0 / 0.9 / 0.8 (less gold on harder)
  final int techPointMultiplier;       // 1 / 1.5 / 2 (more reward)
}
```

### Persistent Upgrades (Upgrade Lab)

Permanent buffs purchased with Tech Points. Apply to ALL missions going forward.

**Categories:**
- **Firepower:** +X% tower damage (5 tiers, each +5%)
- **Fortification:** +X starting lives (3 tiers: +2, +5, +10)
- **Economy:** +X% gold per kill (5 tiers, each +5%)
- **Engineering:** -X% tower build cost (3 tiers: -5%, -10%, -15%)
- **Tactics:** -X% ability cooldown (3 tiers: -10%, -15%, -20%)

Each tier costs progressively more Tech Points.

### Mission Dialog

Simple pre-mission briefing screen:
- Faction commander portrait (placeholder: colored circle with faction icon)
- 2-3 lines of dialog text (typewriter effect)
- "Deploy" button to start mission
- Skippable

---

## Responsive Layout

### iPad (Primary)

```
┌──────────────────────────────────────────────────┐
│ [Lives] [Gold] [Wave 3/15]    [⚡][💣][🔧][📡] │  ← Top HUD bar
├──────────────────────────────────────────────────┤
│                                                  │
│                                                  │
│              GAME GRID (15×9)                    │
│                                                  │
│                                                  │
├──────────────────────────────────────────────────┤
│ [Tower1] [Tower2]  │ Selected Tower Info  │[SEND]│  ← Bottom bar
│                     │ Upgrade A | Upgrade B│[WAVE]│
└──────────────────────────────────────────────────┘
```

### iPhone (Adapted)

- Same layout, smaller grid (12×7)
- Bottom bar collapses: tower selector as horizontal scroll
- Tower info as bottom sheet overlay (not persistent panel)
- Ability buttons smaller, grouped in corner

### Scaling Logic

```dart
// In td_game.dart
@override
void onGameResize(Vector2 size) {
  final maxTileWidth = size.x / mission.gridCols;
  final maxTileHeight = (size.y - hudHeight - bottomBarHeight) / mission.gridRows;
  tileSize = min(maxTileWidth, maxTileHeight);
  gridOffset = Vector2(
    (size.x - tileSize * mission.gridCols) / 2,
    hudHeight + ((size.y - hudHeight - bottomBarHeight) - tileSize * mission.gridRows) / 2,
  );
}
```

---

## Placeholder Art System

All visuals go through `SpriteRegistry` so replacing placeholders requires only asset swaps:

```dart
class SpriteRegistry {
  // Returns placeholder or real sprite based on what's available
  Sprite getTowerSprite(String towerId, int tier, String? branch);
  Sprite getEnemySprite(String enemyId, Faction faction);
  Sprite getProjectileSprite(String projectileType);
  Sprite getEffectSprite(String effectType);
  
  // Placeholder generation
  static Sprite generatePlaceholder({
    required Color color,
    required PlaceholderShape shape,  // circle, square, triangle, hexagon
    required double size,
    String? label,                     // Short text overlay like "T1" or "A2"
  });
}
```

**Placeholder color scheme:**
- Terran: Steel blue (#4682B4), upgrades get brighter
- Synthari: Electric purple (#9B59B6), upgrades add glow effect
- Xenos: Toxic green (#2ECC71), upgrades add organic tendrils (extra circles)
- Enemies: Red variants, bosses have pulsing outline
- Projectiles: Small colored circles/lines matching tower color
- Grid: Light gray buildable, dark gray path, subtle grid lines

---

## Implementation Phases

### Phase 1: Core Engine (Week 1-2)
- [ ] Project setup: Flutter + Flame + dependencies
- [ ] Grid system: rendering, coordinate system, tap detection
- [ ] Single tower type (Terran Gatling): placement, targeting, firing
- [ ] Single enemy type (Grunt): path following, taking damage, dying
- [ ] Basic wave spawning (3 hardcoded waves)
- [ ] Gold economy: earn on kill, spend on tower
- [ ] Win/lose conditions
- [ ] Placeholder rendering system

### Phase 2: Full Tower System (Week 3-4)
- [ ] All 6 towers (2 per faction) with base stats
- [ ] Upgrade tree system (data model + UI)
- [ ] Branching upgrades for all towers
- [ ] Tower selling (70% refund)
- [ ] Tower info panel with upgrade buttons
- [ ] All projectile types (bullet, rocket, beam, chain, AOE, spawned units)
- [ ] Special mechanics: DOT, piercing, chain lightning, ramping damage, spawned units

### Phase 3: Enemy Variety + Combat (Week 5-6)
- [ ] All enemy types: Grunt, Runner, Tank, Shielded, Healer, Boss
- [ ] Enemy resistance system (physical/energy/biological)
- [ ] Armor/shield mechanics
- [ ] Boss abilities (every 5th wave)
- [ ] Damage numbers (floating text)
- [ ] Death effects per enemy type

### Phase 4: Abilities + Economy (Week 7)
- [ ] 4 global abilities with cooldown UI
- [ ] Ability targeting system (tap-to-place for area abilities)
- [ ] Early-send wave mechanic + bonus gold
- [ ] Meta currency (Tech Points) awarded post-mission

### Phase 5: Campaign + Progression (Week 8-9)
- [ ] Faction selection screen
- [ ] Campaign map (linear, 10 missions per faction)
- [ ] Mission briefing with dialog
- [ ] Star rating system
- [ ] Difficulty selection (Normal/Hard/Nightmare)
- [ ] Upgrade Lab screen + persistent upgrades
- [ ] Save/load system (Hive)
- [ ] Victory/defeat screens with rewards

### Phase 6: Polish + iPad/iPhone (Week 10-11)
- [ ] Responsive layout (iPad primary, iPhone adapted)
- [ ] Tower codex/info screen
- [ ] Balance pass on all numbers
- [ ] Performance optimization (object pooling for enemies/projectiles)
- [ ] Smooth animations and transitions
- [ ] Mission dialog typewriter effect

### Phase 7: Content + Launch Prep (Week 12)
- [ ] Design all 30 missions (10 per faction) with unique layouts
- [ ] Wave compositions per mission
- [ ] Audio hooks (prepare for sound integration)
- [ ] App Store assets (screenshots, description)
- [ ] Final balance tuning
- [ ] Bug fixing + edge cases

---

## Key Implementation Patterns

### Object Pooling (Performance Critical)

```dart
class ObjectPool<T extends PoolableComponent> {
  final Queue<T> _pool = Queue();
  final T Function() _factory;
  
  T acquire() {
    if (_pool.isNotEmpty) {
      final obj = _pool.removeFirst();
      obj.activate();
      return obj;
    }
    return _factory();
  }
  
  void release(T obj) {
    obj.deactivate();
    _pool.add(obj);
  }
}

// Use for: enemies, projectiles, damage numbers, effects
// Pre-warm pools at mission start: ~50 enemies, ~100 projectiles
```

### Targeting System

```dart
enum TargetingStrategy { nearest, strongest, weakest, first, last }

class TargetingSystem {
  EnemyComponent? findTarget(
    TowerComponent tower,
    List<EnemyComponent> enemies,
    TargetingStrategy strategy,
  ) {
    final inRange = enemies.where((e) => 
      e.position.distanceTo(tower.position) <= tower.range && e.isAlive
    );
    
    return switch (strategy) {
      TargetingStrategy.nearest => inRange.minByOrNull((e) => e.position.distanceTo(tower.position)),
      TargetingStrategy.strongest => inRange.maxByOrNull((e) => e.currentHp),
      TargetingStrategy.weakest => inRange.minByOrNull((e) => e.currentHp),
      TargetingStrategy.first => inRange.maxByOrNull((e) => e.pathProgress),
      TargetingStrategy.last => inRange.minByOrNull((e) => e.pathProgress),
    };
  }
}
```

### Save System

```dart
@HiveType(typeId: 0)
class PlayerProfile extends HiveObject {
  @HiveField(0) int techPoints;
  @HiveField(1) Faction selectedFaction;
  @HiveField(2) Map<String, MissionProgress> missionProgress;  // missionId → progress
  @HiveField(3) Map<String, int> labUpgrades;                  // upgradeId → tier
  @HiveField(4) Map<String, String> towerBranchChoices;        // Global unlock tracking
}

@HiveType(typeId: 1)
class MissionProgress extends HiveObject {
  @HiveField(0) bool unlocked;
  @HiveField(1) int bestStars;           // 0-3
  @HiveField(2) Map<String, int> bestStarsPerDifficulty;  // difficulty → stars
}
```

### State Management Split

- **Flame world** (in-game): Direct component state. No Bloc overhead for per-frame updates. Towers, enemies, projectiles are Flame components with their own update loops.
- **flutter_bloc** (UI layer): Menu navigation, campaign map state, upgrade lab, tower selection panel. Anything that's Flutter widgets overlaying the game.
- **flame_bloc** bridge: For HUD elements that need to reflect game state (gold display, wave counter, lives). Game systems emit events → Bloc updates → UI rebuilds.

---

## Balance Baseline (Starting Point — Will Need Tuning)

| Stat | Value |
|------|-------|
| Starting gold (Normal) | 200 |
| Starting lives | 20 |
| Basic tower cost | 50-80 gold |
| Grunt HP (Wave 1) | 50 |
| Grunt HP scaling | +15% per wave |
| Gold per grunt kill | 5 |
| Wave count (typical mission) | 15-25 |
| Boss HP | 20× grunt HP of same wave |
| Early send max bonus | 50% of remaining countdown × wave number |
| Tower sell refund | 70% |
| Stars: ★ | Complete mission |
| Stars: ★★ | ≤ 10 lives lost |
| Stars: ★★★ | 0 lives lost |
| Tech Points per star | 10 × difficulty multiplier |

---

## Critical Implementation Notes

1. **Flame version pinning**: Pin exact Flame version in pubspec.yaml. Flame has breaking changes between minors. Start with latest stable and don't upgrade mid-development.

2. **Coordinate systems**: Flame uses a Y-down coordinate system. All grid math should use a `GridCoord` (col, row) that converts to/from `Vector2` screen positions via the grid component. Never mix grid coords and screen coords.

3. **Component lifecycle**: Use `onMount` for initialization, `onRemove` for cleanup. Never reference components after removal. Use the pool pattern to avoid GC pressure from constant enemy creation/destruction.

4. **Flame overlays vs Flutter widgets**: Use Flame's overlay system for in-game UI (HUD, tower panel). Use Flutter widgets for menu screens. Don't nest a full Flutter widget tree inside Flame — use overlays.

5. **iPad multitasking**: Handle `didChangeMetrics` for split-screen / slide-over on iPad. Grid must recompute on resize.

6. **Touch handling priority**: Game grid tap → Tower info panel tap → Ability button tap. Use Flame's `HasTappables` mixin and priority system. Bottom bar UI should intercept touches before they reach the grid.

7. **Performance targets**: 60fps with 50+ enemies on screen simultaneously. Profile early. Main bottlenecks will be: collision detection (use spatial hash grid, not O(n²)), projectile rendering (use object pools), path interpolation (cache bezier calculations).

8. **Asset abstraction is non-negotiable**: Every visual element must go through `SpriteRegistry`. When you later add pixel art, you should be able to drop sprites into `assets/sprites/`, update the registry mapping, and see them in-game without touching any game logic.

---

## Future Expansion Hooks (Design Now, Build Later)

Build these interfaces/abstractions now even though implementation comes later:

- **Multi-phase missions**: `Mission` model already supports a `phases` list. Phase 1 could be "defend the wall", phase 2 "escort the convoy". Don't implement yet but don't block it.
- **Hero system**: `AbilitySystem` should support ability sources (global vs hero). Heroes will be draggable units with their own abilities. Keep ability source generic.
- **Faction-specific abilities**: Ability definitions should have an optional `faction` filter. Global abilities have `faction: null`.
- **Tower slots 3-5**: The tower selector UI should handle variable tower counts per faction. Don't hardcode to 2.
- **Multiplayer leaderboards**: `MissionProgress` should track score (not just stars) for future leaderboard use.
- **Sound**: `AudioService` with play/stop/volume methods that currently no-op. Wire in later.
- **Localization**: Use Flutter's `intl` package structure from day one. All player-facing strings via ARB files even if English-only for now.

---

## First File to Create

Start with `lib/config/game_config.dart` containing all balance constants, then `lib/models/` with all data models. Get the data layer right before writing any game logic. The models are the contract — everything else implements against them.
