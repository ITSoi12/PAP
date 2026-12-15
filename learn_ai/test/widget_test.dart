import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

import 'package:learn_ai/main.dart';

void main() {
  testWidgets('displays a blank white page', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));
    expect(app.debugShowCheckedModeBanner, isFalse);
    expect(scaffold.backgroundColor, Colors.white);
    expect(find.byType(AppBar), findsNothing);
    expect(find.byType(FloatingActionButton), findsNothing);
    expect(find.text('Flutter Demo Home Page'), findsNothing);
  });
}
