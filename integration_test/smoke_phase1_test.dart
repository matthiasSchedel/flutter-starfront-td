import 'package:flutter_test/flutter_test.dart';

import 'package:starfront_td/app.dart';
import 'package:starfront_td/services/save_service.dart';

void main() {
  testWidgets('app boots to menu', (tester) async {
    await tester.pumpWidget(StarfrontTdApp(saveService: SaveService()));
    await tester.pumpAndSettle();

    expect(find.text('Starfront TD'), findsOneWidget);
  });
}
