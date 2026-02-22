import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../config/faction_config.dart';
import '../game/rendering/sprite_registry.dart';
import '../models/enemy.dart';
import '../models/faction.dart';
import '../models/tower.dart';
import '../utils/navigation_utils.dart';

class TowerCodexScreen extends StatefulWidget {
  const TowerCodexScreen({super.key});

  @override
  State<TowerCodexScreen> createState() => _TowerCodexScreenState();
}

class _TowerCodexScreenState extends State<TowerCodexScreen> {
  final SpriteRegistry _spriteRegistry = SpriteRegistry();
  bool _manifestLoaded = false;

  List<TowerDefinition> get _towers => Faction.values
      .expand<TowerDefinition>(
        (faction) =>
            FactionConfig.towersByFaction[faction] ?? const <TowerDefinition>[],
      )
      .toList(growable: false);

  @override
  void initState() {
    super.initState();
    _loadManifest();
  }

  Future<void> _loadManifest() async {
    await _spriteRegistry.loadManifest();
    if (!mounted) {
      return;
    }
    setState(() {
      _manifestLoaded = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final towers = _towers;
    final enemyTypes = EnemyType.values;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => popOrGo(context, '/'),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text('Tower Codex'),
        actions: [
          IconButton(
            onPressed: () => context.go('/'),
            icon: const Icon(Icons.home),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final useGrid = constraints.maxWidth >= 1000;
          return AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: useGrid
                ? _buildGridLayout(
                    towers: towers,
                    enemyTypes: enemyTypes,
                    width: constraints.maxWidth,
                  )
                : _buildListLayout(towers: towers, enemyTypes: enemyTypes),
          );
        },
      ),
    );
  }

  Widget _buildGridLayout({
    required List<TowerDefinition> towers,
    required List<EnemyType> enemyTypes,
    required double width,
  }) {
    final towerColumns = width >= 1400 ? 4 : 3;
    final unitColumns = width >= 1400 ? 5 : 4;

    return SingleChildScrollView(
      key: const ValueKey('codex_grid'),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionHeader(
            title: 'Tower Arsenal',
            subtitle: _manifestLoaded
                ? 'Faction tower bases and base costs'
                : 'Loading sprite index...',
          ),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: towers.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: towerColumns,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.7,
            ),
            itemBuilder: (context, index) => _towerCard(towers[index]),
          ),
          const SizedBox(height: 22),
          const _SectionHeader(
            title: 'Enemy Units',
            subtitle: 'Core enemy archetypes encountered in mission waves',
          ),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: enemyTypes.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: unitColumns,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.55,
            ),
            itemBuilder: (context, index) => _unitCard(enemyTypes[index]),
          ),
        ],
      ),
    );
  }

  Widget _buildListLayout({
    required List<TowerDefinition> towers,
    required List<EnemyType> enemyTypes,
  }) {
    return ListView(
      key: const ValueKey('codex_list'),
      padding: const EdgeInsets.all(16),
      children: [
        _SectionHeader(
          title: 'Tower Arsenal',
          subtitle: _manifestLoaded
              ? 'Faction tower bases and base costs'
              : 'Loading sprite index...',
        ),
        const SizedBox(height: 10),
        ...towers.map(_towerCard),
        const SizedBox(height: 18),
        const _SectionHeader(
          title: 'Enemy Units',
          subtitle: 'Core enemy archetypes encountered in mission waves',
        ),
        const SizedBox(height: 10),
        ...enemyTypes.map(_unitCard),
      ],
    );
  }

  Widget _towerCard(TowerDefinition tower) {
    final spritePath = _manifestLoaded
        ? _spriteRegistry.towerBaseAssetPath(tower.id)
        : null;

    return Card(
      key: ValueKey('codex_tower_card_${tower.id}'),
      color: const Color(0xB30B1224),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
      ),
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            _thumbnail(
              assetPath: spritePath,
              fallback: Icons.gps_fixed,
              size: 54,
              tint: null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    tower.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Base cost: ${tower.baseCost}g',
                    style: const TextStyle(color: Color(0xFFCBD5E1)),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Faction: ${tower.faction.displayName}',
                    style: const TextStyle(color: Color(0xFF94A3B8)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _unitCard(EnemyType type) {
    final spritePath = _manifestLoaded
        ? _spriteRegistry.enemyAssetPath(
            faction: Faction.terran,
            enemyId: type.name,
          )
        : null;

    return Card(
      key: ValueKey('codex_unit_card_${type.name}'),
      color: const Color(0xB30B1224),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
      ),
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            _thumbnail(
              assetPath: spritePath,
              fallback: Icons.android,
              size: 48,
              tint: null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _enemyLabel(type),
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Archetype: ${type.name}',
                    style: const TextStyle(color: Color(0xFF94A3B8)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _thumbnail({
    required String? assetPath,
    required IconData fallback,
    required double size,
    required Color? tint,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: size,
        height: size,
        color: const Color(0x50111827),
        child: assetPath == null
            ? Icon(fallback, size: size * 0.5)
            : Image.asset(
                assetPath,
                fit: BoxFit.cover,
                color: tint,
                errorBuilder: (_, _, _) => Icon(fallback, size: size * 0.5),
              ),
      ),
    );
  }

  String _enemyLabel(EnemyType type) {
    switch (type) {
      case EnemyType.grunt:
        return 'Grunt';
      case EnemyType.runner:
        return 'Runner';
      case EnemyType.tank:
        return 'Tank';
      case EnemyType.shielded:
        return 'Shielded';
      case EnemyType.healer:
        return 'Healer';
      case EnemyType.boss:
        return 'Boss';
    }
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 2),
        Text(subtitle, style: const TextStyle(color: Color(0xFF94A3B8))),
      ],
    );
  }
}
