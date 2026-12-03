import 'package:flutter_test/flutter_test.dart';

import 'package:pocket_tracker/main.dart';

void main() {
  testWidgets('PocketTrackerApp displays balance, header, and expenses', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PocketTrackerApp());

    expect(find.text('Monthly Allowance'), findsOneWidget);
    expect(find.text('Budget Left: \$120.00'), findsOneWidget);
    expect(find.text('Coffee'), findsOneWidget);
    expect(find.text('Transport'), findsOneWidget);
    expect(find.text('Shopping'), findsOneWidget);

    await tester.tap(find.text('Add \$10'));
    await tester.pump();

    expect(find.text('Budget Left: \$130.00'), findsOneWidget);
  });
}
