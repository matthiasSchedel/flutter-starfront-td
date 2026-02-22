import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:starfront_td/app.dart';
import 'package:starfront_td/services/save_service.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('main menu to mission and back to campaign', (tester) async {
    await tester.pumpWidget(StarfrontTdApp(saveService: SaveService()));
    await tester.pumpAndSettle();

    expect(find.text('Starfront TD'), findsOneWidget);

    await tester.tap(find.text('Campaign'));
    await tester.pumpAndSettle();
    expect(find.text('Choose Faction'), findsOneWidget);

    await tester.tap(find.text('Terrans'));
    await tester.pumpAndSettle();
    expect(find.text('Campaign Map'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.play_arrow).first);
    await tester.pumpAndSettle();
    expect(find.text('Deploy'), findsOneWidget);

    await tester.tap(find.text('Deploy'));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('Exit'), findsOneWidget);

    await tester.tap(find.text('Exit'));
    await tester.pumpAndSettle();
    expect(find.text('Deploy'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back).first);
    await tester.pumpAndSettle();
    expect(find.text('Campaign Map'), findsOneWidget);
  });
}
