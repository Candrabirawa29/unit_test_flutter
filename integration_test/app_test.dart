import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:unit_testing/main.dart' as app;
import 'package:flutter/material.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Tes alur login sukses', (WidgetTester tester) async {
    app.main(); 
    await tester.pumpAndSettle(); 

    await tester.enterText(find.byType(TextFormField).at(0), 'contoh@email.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'password123');

    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

  });

  testWidgets('Tes alur login gagal', (WidgetTester tester) async {
    app.main();
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'salah');
    await tester.enterText(find.byType(TextFormField).at(1), '');

    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

  });
}