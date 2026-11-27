
import 'package:flutter_test/flutter_test.dart';
import 'package:campusfinder/main.dart';

void main() {
  testWidgets('CampusFinder app renders', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(MyApp), findsOneWidget);
  });
}
