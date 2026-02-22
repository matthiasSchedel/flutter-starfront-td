import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:starfront_td/bloc/profile_bloc.dart';
import 'package:starfront_td/models/mission.dart';
import 'package:starfront_td/screens/faction_select_screen.dart';
import 'package:starfront_td/screens/mission_briefing_screen.dart';
import 'package:starfront_td/services/save_service.dart';
import 'package:starfront_td/widgets/ability_bar.dart';

void main() {
  testWidgets('ability bar renders generated ability icons', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AbilityBar(cooldownFor: (_) => 0, onAbilityTapped: (_) {}),
        ),
      ),
    );

    expect(
      find.byKey(const Key('ability_icon_orbital_strike')),
      findsOneWidget,
    );
    expect(find.byKey(const Key('ability_icon_slow_field')), findsOneWidget);
    expect(find.byKey(const Key('ability_icon_repair_drone')), findsOneWidget);
    expect(find.byKey(const Key('ability_icon_emp_burst')), findsOneWidget);
  });

  testWidgets('faction select renders commander portraits', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider(
          create: (_) => ProfileBloc(saveService: SaveService()),
          child: const FactionSelectScreen(),
        ),
      ),
    );

    expect(find.byKey(const Key('faction_commander_terran')), findsOneWidget);
    expect(find.byKey(const Key('faction_commander_synthari')), findsOneWidget);
    expect(find.byKey(const Key('faction_commander_xenos')), findsOneWidget);
  });

  testWidgets('mission briefing shows commander portrait art', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider(
          create: (_) => ProfileBloc(saveService: SaveService()),
          child: const MissionBriefingScreen(
            missionId: 'terran_01',
            difficulty: Difficulty.normal,
          ),
        ),
      ),
    );

    await tester.pump(const Duration(milliseconds: 50));
    expect(
      find.byKey(const Key('briefing_commander_portrait')),
      findsOneWidget,
    );
  });
}
