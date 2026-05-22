import 'package:flutter_test/flutter_test.dart';

import 'package:bubble/main.dart';

void main() {
  testWidgets('Bubble welcome screen loads', (WidgetTester tester) async {
    await tester.pumpWidget(const BubbleApp());
    expect(find.text('Bubble'), findsOneWidget);
    expect(find.text('Get started'), findsOneWidget);
  });
}
