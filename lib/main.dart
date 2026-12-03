import 'package:flutter/material.dart';
import 'models/place_item.dart';
import 'widgets/place_card.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const PlacesScreen(),
    );
  }
}

class PlacesScreen extends StatelessWidget {
  const PlacesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Маллямов Рузаль Разилевич | ПИ-32',
          style: TextStyle(fontSize: 16),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: samplePlaces.length,
        itemBuilder: (context, index) {
          final place = samplePlaces[index];
          return PlaceCard(place: place);
        },
      ),
    );
  }
}