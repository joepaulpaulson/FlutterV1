import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:pocket_tracker/main.dart';

void main() {
  testWidgets('PocketTrackerApp navigates, adds, and removes expenses', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PocketTrackerApp());

    expect(find.text('Monthly Allowance'), findsOneWidget);
    expect(find.text('Budget Left: \$120.00'), findsOneWidget);
    expect(find.text('Total Spent: \$0.00'), findsOneWidget);

    await tester.tap(find.text('Add \$10'));
    await tester.pump();

    expect(find.text('Budget Left: \$130.00'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'Coffee');
    await tester.enterText(fields.at(1), '4.50');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Add Expense'));
    await tester.pumpAndSettle();

    expect(find.text('Coffee'), findsOneWidget);
    expect(find.text('Total Spent: \$4.50'), findsOneWidget);
    expect(find.text('Budget Left: \$125.50'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.delete));
    await tester.pump();

    expect(find.text('Coffee'), findsNothing);
    expect(find.text('Total Spent: \$0.00'), findsOneWidget);
    expect(find.text('Budget Left: \$130.00'), findsOneWidget);
  });
}
