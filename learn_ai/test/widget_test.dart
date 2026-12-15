import 'package:flutter_test/flutter_test.dart';
import 'package:learn_ai/main.dart';

void main() {
  testWidgets('App carrega', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(MyApp), findsOneWidget);
  });
}