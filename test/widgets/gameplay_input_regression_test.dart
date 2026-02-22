import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:starfront_td/bloc/game_hud_bloc.dart';
import 'package:starfront_td/bloc/mission_flow_bloc.dart';
import 'package:starfront_td/bloc/profile_bloc.dart';
import 'package:starfront_td/config/mission_config.dart';
import 'package:starfront_td/models/mission.dart';
import 'package:starfront_td/screens/game_screen.dart';
import 'package:starfront_td/services/save_service.dart';
import 'package:starfront_td/utils/grid_utils.dart';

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

  testWidgets('tablet map tap places tower and updates tower info panel', (
    tester,
  ) async {
    await setViewport(tester, const Size(1366, 1024));

    await tester.pumpWidget(
      _wrapGame(
        const GameScreen(missionId: 'terran_01', difficulty: Difficulty.normal),
      ),
    );
    await tester.pump(const Duration(seconds: 2));
    expect(find.text('Select a tower on the grid'), findsOneWidget);

    final mission = MissionConfig.phaseOneMission;
    final gameFinder = find.byWidgetPredicate((widget) => widget is GameWidget);
    final gameTopLeft = tester.getTopLeft(gameFinder);
    final gameSize = tester.getSize(gameFinder);
    final geometry = GridUtils.computeGeometry(
      viewport: Vector2(gameSize.width, gameSize.height),
      mission: mission,
    );
    final target = GridUtils.toWorld(
      coord: const GridCoord(col: 12, row: 2),
      tileSize: geometry.tileSize,
      offset: geometry.gridOffset,
    );
    final tapOffset = Offset(
      gameTopLeft.dx + target.x,
      gameTopLeft.dy + target.y,
    );

    for (var attempt = 0; attempt < 4; attempt++) {
      if (find.text('Sell (70%)').evaluate().isNotEmpty) {
        break;
      }
      await tester.tapAt(tapOffset);
      await tester.pump(const Duration(milliseconds: 300));
    }

    expect(find.byKey(const ValueKey('tower_info_panel')), findsOneWidget);
    expect(find.text('Sell (70%)'), findsOneWidget);
  });
}
