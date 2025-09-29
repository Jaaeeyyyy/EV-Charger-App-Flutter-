import 'package:flutter_test/flutter_test.dart';
import 'package:ev_charger_app/main.dart';

void main() {
  testWidgets('App builds without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    // Ensure that the root widget is built
    expect(find.byType(MyApp), findsOneWidget);
  });
}