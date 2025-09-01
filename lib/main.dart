import 'package:flutter/material.dart';
import 'package:unit_testing/widgets/login_form.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Login App')),
        body: const Center(child: LoginForm()), 
      ),
    );
  }
}