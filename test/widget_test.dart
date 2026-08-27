import 'package:flutter_test/flutter_test.dart';

import 'package:task3_main_cross_alignment/main.dart';

void main() {
  testWidgets('shows the Row CrossAxisAlignment baseline example', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const AlignmentApp());

    expect(find.text('Task 3 - Otero'), findsOneWidget);
    expect(find.byType(RowCrossBaselineExample), findsOneWidget);
  });
}
