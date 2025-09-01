import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:unit_testing/widgets/login_form.dart';

void main() {
  testWidgets('Form login harus ada input email, password, dan tombol', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginForm()));

    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });

  testWidgets('Tombol login bisa di-tap', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginForm()));

    await tester.enterText(find.byType(TextFormField).at(0), 'contoh@email.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'password');

    await tester.tap(find.text('Login'));
    await tester.pump(); 
  });
}