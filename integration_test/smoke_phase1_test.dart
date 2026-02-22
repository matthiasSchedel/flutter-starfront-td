import 'package:flutter_test/flutter_test.dart';

import 'package:starfront_td/app.dart';

void main() {
  testWidgets('app boots to menu', (tester) async {
    await tester.pumpWidget(StarfrontTdApp());
    await tester.pumpAndSettle();

    expect(find.text('Starfront TD'), findsOneWidget);
  });
}
