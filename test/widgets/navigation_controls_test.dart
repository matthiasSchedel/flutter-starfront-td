import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:starfront_td/bloc/profile_bloc.dart';
import 'package:starfront_td/models/mission.dart';
import 'package:starfront_td/screens/campaign_map_screen.dart';
import 'package:starfront_td/screens/defeat_screen.dart';
import 'package:starfront_td/screens/faction_select_screen.dart';
import 'package:starfront_td/screens/mission_briefing_screen.dart';
import 'package:starfront_td/screens/tower_codex_screen.dart';
import 'package:starfront_td/screens/upgrade_lab_screen.dart';
import 'package:starfront_td/screens/victory_screen.dart';
import 'package:starfront_td/services/save_service.dart';

Widget _withProfile(Widget child) {
  return MaterialApp(
    home: BlocProvider(
      create: (_) => ProfileBloc(saveService: SaveService()),
      child: child,
    ),
  );
}

void main() {
  testWidgets('faction screen exposes back and home', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: FactionSelectScreen()));
    expect(find.byIcon(Icons.arrow_back), findsOneWidget);
    expect(find.byIcon(Icons.home), findsOneWidget);
  });

  testWidgets('campaign screen exposes back and home', (tester) async {
    await tester.pumpWidget(_withProfile(const CampaignMapScreen()));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.arrow_back), findsOneWidget);
    expect(find.byIcon(Icons.home), findsOneWidget);
  });

  testWidgets('briefing screen exposes back and home', (tester) async {
    await tester.pumpWidget(
      _withProfile(
        const MissionBriefingScreen(
          missionId: 'terran_01',
          difficulty: Difficulty.normal,
        ),
      ),
    );
    expect(find.byIcon(Icons.arrow_back), findsOneWidget);
    expect(find.byIcon(Icons.home), findsOneWidget);
  });

  testWidgets('upgrade lab screen exposes back and home', (tester) async {
    await tester.pumpWidget(_withProfile(const UpgradeLabScreen()));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.arrow_back), findsOneWidget);
    expect(find.byIcon(Icons.home), findsOneWidget);
  });

  testWidgets('codex screen exposes back and home', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: TowerCodexScreen()));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.arrow_back), findsOneWidget);
    expect(find.byIcon(Icons.home), findsOneWidget);
  });

  testWidgets('victory screen exposes back and home', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: VictoryScreen(stars: 3, techPoints: 20)),
    );
    expect(find.byIcon(Icons.arrow_back), findsOneWidget);
    expect(find.byIcon(Icons.home), findsOneWidget);
  });

  testWidgets('defeat screen exposes back and home', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: DefeatScreen()));
    expect(find.byIcon(Icons.arrow_back), findsOneWidget);
    expect(find.byIcon(Icons.home), findsOneWidget);
  });
}
