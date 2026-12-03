import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Маллямов Рузаль Разилевич | Группа ПИ-32',
            style: TextStyle(fontSize: 16),
          ),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        body: const Center(
          child: Text(
            'Лабораторная работа №1',
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}