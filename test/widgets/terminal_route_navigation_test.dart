import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:starfront_td/screens/defeat_screen.dart';
import 'package:starfront_td/screens/victory_screen.dart';

GoRouter _routerFor({
  required String initialLocation,
  required Widget victory,
  required Widget defeat,
}) {
  return GoRouter(
    initialLocation: initialLocation,
    routes: [
      GoRoute(
        path: '/campaign',
        builder: (context, state) => const Scaffold(body: Text('Campaign Map')),
      ),
      GoRoute(path: '/victory', builder: (context, state) => victory),
      GoRoute(path: '/defeat', builder: (context, state) => defeat),
    ],
  );
}

void main() {
  testWidgets('victory buttons navigate back to campaign', (tester) async {
    final router = _routerFor(
      initialLocation: '/victory',
      victory: const VictoryScreen(stars: 2, techPoints: 10),
      defeat: const DefeatScreen(),
    );
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Back to Campaign'));
    await tester.pumpAndSettle();
    expect(find.text('Campaign Map'), findsOneWidget);
  });

  testWidgets('defeat button navigates back to campaign', (tester) async {
    final router = _routerFor(
      initialLocation: '/defeat',
      victory: const VictoryScreen(stars: 2, techPoints: 10),
      defeat: const DefeatScreen(),
    );
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Retry Later'));
    await tester.pumpAndSettle();
    expect(find.text('Campaign Map'), findsOneWidget);
  });
}
