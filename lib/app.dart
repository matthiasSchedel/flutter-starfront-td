import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'bloc/campaign_bloc.dart';
import 'bloc/game_hud_bloc.dart';
import 'bloc/mission_flow_bloc.dart';
import 'bloc/profile_bloc.dart';
import 'bloc/upgrade_lab_bloc.dart';
import 'config/mission_config.dart';
import 'models/mission.dart';
import 'screens/campaign_map_screen.dart';
import 'screens/defeat_screen.dart';
import 'screens/faction_select_screen.dart';
import 'screens/game_screen.dart';
import 'screens/main_menu_screen.dart';
import 'screens/mission_briefing_screen.dart';
import 'screens/tower_codex_screen.dart';
import 'screens/upgrade_lab_screen.dart';
import 'screens/victory_screen.dart';
import 'services/save_service.dart';

Difficulty _difficultyFromQuery(String? raw) {
  if (raw == null) {
    return Difficulty.normal;
  }
  for (final difficulty in Difficulty.values) {
    if (difficulty.name == raw) {
      return difficulty;
    }
  }
  return Difficulty.normal;
}

class StarfrontTdApp extends StatelessWidget {
  StarfrontTdApp({super.key, required this.saveService});

  final SaveService saveService;

  final GoRouter _router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const MainMenuScreen()),
      GoRoute(
        path: '/factions',
        builder: (context, state) => const FactionSelectScreen(),
      ),
      GoRoute(
        path: '/campaign',
        builder: (context, state) => const CampaignMapScreen(),
      ),
      GoRoute(
        path: '/briefing',
        builder: (context, state) {
          final missionId =
              state.uri.queryParameters['mission'] ??
              MissionConfig.phaseOneMission.id;
          final difficulty = _difficultyFromQuery(
            state.uri.queryParameters['difficulty'],
          );
          return MissionBriefingScreen(
            missionId: missionId,
            difficulty: difficulty,
          );
        },
      ),
      GoRoute(
        path: '/game',
        builder: (context, state) {
          final missionId =
              state.uri.queryParameters['mission'] ??
              MissionConfig.phaseOneMission.id;
          final difficulty = _difficultyFromQuery(
            state.uri.queryParameters['difficulty'],
          );
          final preset = state.uri.queryParameters['preset'];
          return GameScreen(
            missionId: missionId,
            difficulty: difficulty,
            preset: preset,
          );
        },
      ),
      GoRoute(
        path: '/victory',
        builder: (context, state) {
          final stars =
              int.tryParse(state.uri.queryParameters['stars'] ?? '') ?? 1;
          final tech =
              int.tryParse(state.uri.queryParameters['tech'] ?? '') ?? 0;
          return VictoryScreen(stars: stars, techPoints: tech);
        },
      ),
      GoRoute(
        path: '/defeat',
        builder: (context, state) => const DefeatScreen(),
      ),
      GoRoute(
        path: '/lab',
        builder: (context, state) => const UpgradeLabScreen(),
      ),
      GoRoute(
        path: '/codex',
        builder: (context, state) => const TowerCodexScreen(),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => CampaignBloc()),
        BlocProvider(
          create: (_) =>
              ProfileBloc(saveService: saveService)
                ..add(const ProfileEvent.hydrate()),
        ),
        BlocProvider(create: (_) => UpgradeLabBloc()),
        BlocProvider(create: (_) => GameHudBloc()),
        BlocProvider(create: (_) => MissionFlowBloc()),
      ],
      child: MaterialApp.router(
        title: 'Starfront TD',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF0EA5E9),
            brightness: Brightness.dark,
          ),
          scaffoldBackgroundColor: const Color(0xFF020617),
        ),
        routerConfig: _router,
      ),
    );
  }
}
