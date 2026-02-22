import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:starfront_td/bloc/game_hud_bloc.dart';
import 'package:starfront_td/bloc/mission_flow_bloc.dart';
import 'package:starfront_td/bloc/profile_bloc.dart';
import 'package:starfront_td/models/mission.dart';
import 'package:starfront_td/screens/game_screen.dart';
import 'package:starfront_td/screens/tower_codex_screen.dart';
import 'package:starfront_td/services/save_service.dart';

Widget _wrapGame(Widget child) {
  return MultiBlocProvider(
    providers: [
      BlocProvider(create: (_) => GameHudBloc()),
      BlocProvider(create: (_) => MissionFlowBloc()),
      BlocProvider(create: (_) => ProfileBloc(saveService: SaveService())),
    ],
    child: MaterialApp(home: child),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<void> setViewport(WidgetTester tester, Size size) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    addTearDown(() {
      tester.view.resetDevicePixelRatio();
      tester.view.resetPhysicalSize();
    });
  }

  testWidgets('game screen uses tablet bottom panel on iPad-like size', (
    tester,
  ) async {
    await setViewport(tester, const Size(1366, 1024));

    await tester.pumpWidget(
      _wrapGame(
        const GameScreen(missionId: 'terran_01', difficulty: Difficulty.normal),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.byKey(const ValueKey('tablet_bottom_panel')), findsOneWidget);
    expect(find.byKey(const ValueKey('phone_bottom_overlay')), findsNothing);
    final panelSize = tester.getSize(
      find.byKey(const ValueKey('tablet_bottom_panel')),
    );
    expect(panelSize.height, lessThan(180));
  });

  testWidgets('game screen uses phone overlay on iPhone-like size', (
    tester,
  ) async {
    await setViewport(tester, const Size(844, 390));

    await tester.pumpWidget(
      _wrapGame(
        const GameScreen(missionId: 'terran_01', difficulty: Difficulty.normal),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.byKey(const ValueKey('phone_bottom_overlay')), findsOneWidget);
    expect(find.byKey(const ValueKey('tablet_bottom_panel')), findsNothing);
  });

  testWidgets('game screen adapts when surface size changes at runtime', (
    tester,
  ) async {
    await setViewport(tester, const Size(1366, 1024));

    await tester.pumpWidget(
      _wrapGame(
        const GameScreen(missionId: 'terran_01', difficulty: Difficulty.normal),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byKey(const ValueKey('tablet_bottom_panel')), findsOneWidget);

    tester.view.physicalSize = const Size(932, 430);
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byKey(const ValueKey('phone_bottom_overlay')), findsOneWidget);
    expect(find.byKey(const ValueKey('tablet_bottom_panel')), findsNothing);
  });

  testWidgets('tower codex switches between list and grid layouts', (
    tester,
  ) async {
    await setViewport(tester, const Size(932, 430));
    await tester.pumpWidget(const MaterialApp(home: TowerCodexScreen()));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('codex_list')), findsOneWidget);

    tester.view.physicalSize = const Size(1366, 1024);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('codex_grid')), findsOneWidget);
  });

  testWidgets('tower codex shows tower and unit sections with cards', (
    tester,
  ) async {
    await setViewport(tester, const Size(1366, 1024));
    await tester.pumpWidget(const MaterialApp(home: TowerCodexScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Tower Arsenal'), findsOneWidget);
    expect(find.text('Enemy Units'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('codex_tower_card_terran_gatling')),
      findsOneWidget,
    );
    expect(find.byKey(const ValueKey('codex_unit_card_grunt')), findsOneWidget);
  });
}
