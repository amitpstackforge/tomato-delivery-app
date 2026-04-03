import 'package:flutter_test/flutter_test.dart';

import 'package:tomato/app/tomato_app.dart';

void main() {
  testWidgets('renders Tomato home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const TomatoApp());

    expect(find.text('Search "Cherry Tomato Pasta"'), findsOneWidget);
    expect(find.text('Biryani'), findsOneWidget);
  });
}
