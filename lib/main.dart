import 'package:flutter/material.dart';
import 'models/place_item.dart';
import 'screens/place_detail_screen.dart';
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

class PlacesScreen extends StatefulWidget {
  const PlacesScreen({super.key});

  @override
  State<PlacesScreen> createState() => _PlacesScreenState();
}

class _PlacesScreenState extends State<PlacesScreen> {
  // Храним id карточек, которым поставили лайк
  final Set<String> _likedIds = {};

  void _toggleLike(PlaceItem place) {
    final wasLiked = _likedIds.contains(place.id);

    setState(() {
      if (wasLiked) {
        _likedIds.remove(place.id);
      } else {
        _likedIds.add(place.id);
      }
    });

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          wasLiked
              ? 'Убрано из избранного: ${place.title}'
              : 'Лайк поставлен: ${place.title} ❤️',
        ),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _openDetails(PlaceItem place) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PlaceDetailScreen(
          place: place,
          isLiked: _likedIds.contains(place.id),
          onToggleLike: () => _toggleLike(place),
        ),
      ),
    );
  }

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
        actions: [
          // Маленький счётчик лайков в шапке
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Row(
              children: [
                const Icon(Icons.favorite, size: 20),
                const SizedBox(width: 4),
                Text(
                  '${_likedIds.length}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: samplePlaces.length,
        itemBuilder: (context, index) {
          final place = samplePlaces[index];
          return PlaceCard(
            place: place,
            isLiked: _likedIds.contains(place.id),
            onLikeTap: () => _toggleLike(place),
            onTap: () => _openDetails(place),
          );
        },
      ),
    );
  }
}