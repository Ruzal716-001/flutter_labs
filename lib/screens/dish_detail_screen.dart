import 'package:flutter/material.dart';
import '../models/dish.dart';

class DishDetailScreen extends StatefulWidget {
  final Dish dish;
  final bool isLiked;
  final VoidCallback onToggleLike;

  const DishDetailScreen({
    super.key,
    required this.dish,
    required this.isLiked,
    required this.onToggleLike,
  });

  @override
  State<DishDetailScreen> createState() => _DishDetailScreenState();
}

class _DishDetailScreenState extends State<DishDetailScreen> {
  late bool _isLiked;

  @override
  void initState() {
    super.initState();
    _isLiked = widget.isLiked;
  }

  void _handleLike() {
    setState(() {
      _isLiked = !_isLiked;
    });
    widget.onToggleLike();
  }

  @override
  Widget build(BuildContext context) {
    final dish = widget.dish;

    return Scaffold(
      appBar: AppBar(
        title: Text(dish.name),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: _handleLike,
            icon: Icon(
              _isLiked ? Icons.favorite : Icons.favorite_border,
              color: _isLiked ? Colors.white : Colors.white70,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: 'dish_image_${dish.id}',
              child: dish.imageUrl.isNotEmpty
                  ? Image.network(
                dish.imageUrl,
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    _buildPlaceholder(),
              )
                  : _buildPlaceholder(),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          dish.name,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Text(
                        '${dish.price.toStringAsFixed(0)} ₽',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepOrange.shade700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    children: [
                      Chip(
                        avatar: const Icon(Icons.category, size: 18),
                        label: Text(dish.categoryName),
                      ),
                      if (dish.labelName.isNotEmpty)
                        Chip(
                          avatar: const Icon(Icons.local_offer, size: 18),
                          label: Text(dish.labelName),
                        ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Описание блюда',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    dish.description,
                    style: const TextStyle(fontSize: 16, height: 1.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      height: 250,
      width: double.infinity,
      color: Colors.orange.shade50,
      child: Icon(
        Icons.fastfood_rounded,
        size: 72,
        color: Colors.deepOrange.shade300,
      ),
    );
  }
}