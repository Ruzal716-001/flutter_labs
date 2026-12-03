import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'repositories/dish_repository.dart';
import 'screens/dishes_screen.dart';

void main() {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'http://10.0.2.2:5174',
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 5),
    ),
  );

  final DishRepository dishRepository = DishRepositoryImpl(dio);

  runApp(MyApp(dishRepository: dishRepository));
}

class MyApp extends StatelessWidget {
  final DishRepository dishRepository;

  const MyApp({super.key, required this.dishRepository});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: DishesScreen(repository: dishRepository),
    );
  }
}