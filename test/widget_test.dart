import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:starfront_td/app.dart';
import 'package:starfront_td/services/save_service.dart';

void main() {
  testWidgets('main menu renders', (WidgetTester tester) async {
    await tester.pumpWidget(StarfrontTdApp(saveService: SaveService()));
    expect(find.text('Starfront TD'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('main_menu_debug_test_button')),
      findsOneWidget,
    );
  });
}
