import 'package:flutter_test/flutter_test.dart';
import 'package:lacucina/main.dart';

void main() {
  testWidgets('App renders smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const LaCucinaApp());
    expect(find.byType(LaCucinaApp), findsOneWidget);
  });
}
