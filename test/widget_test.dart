import 'package:flutter_test/flutter_test.dart';

import 'package:tomato/main.dart';

void main() {
  testWidgets('renders Tomato home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const TomatoApp());

    expect(find.text('Tomato'), findsNWidgets(2));
    expect(find.text('A fresh Flutter starter app is ready.'), findsOneWidget);
    expect(find.text('Grow Tomato'), findsOneWidget);
  });
}
