import 'package:flutter_test/flutter_test.dart';

import 'package:starfront_td/app.dart';

void main() {
  testWidgets('main menu renders', (WidgetTester tester) async {
    await tester.pumpWidget(StarfrontTdApp());
    expect(find.text('Starfront TD'), findsOneWidget);
  });
}
