// lib/main.dart

import 'package:flutter/material.dart';
import 'package:interactive_app/screens/pizza_page.dart';

void main() {
  runApp(const PizzaBuilderApp());
}

class PizzaBuilderApp extends StatelessWidget {
  const PizzaBuilderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pizza Builder',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.deepOrange, useMaterial3: true),
      home: const PizzaBuilderPage(),
    );
  }
}
