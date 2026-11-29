
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('News Reader app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const NewsReaderApp());

    expect(find.text('News Reader'), findsOneWidget);
  });
}
