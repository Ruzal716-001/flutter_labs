import 'package:flutter/material.dart';
import '../models/dish.dart';

class DishCard extends StatelessWidget {
  final Dish dish;
  final bool isLiked;
  final VoidCallback onLikeTap;
  final VoidCallback onTap;

  const DishCard({
    super.key,
    required this.dish,
    required this.isLiked,
    required this.onLikeTap,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: 'dish_image_${dish.id}',
              child: dish.imageUrl.isNotEmpty
                  ? Image.network(
                dish.imageUrl,
                height: 170,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    _buildPlaceholder(),
              )
                  : _buildPlaceholder(),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 8, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          dish.name,
                          style: const TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Text(
                        '${dish.price.toStringAsFixed(0)} ₽',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepOrange.shade700,
                        ),
                      ),
                      IconButton(
                        onPressed: onLikeTap,
                        icon: Icon(
                          isLiked ? Icons.favorite : Icons.favorite_border,
                          color: isLiked ? Colors.red : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  Wrap(
                    spacing: 8,
                    children: [
                      Chip(
                        label: Text(dish.categoryName),
                        visualDensity: VisualDensity.compact,
                        backgroundColor: Colors.orange.shade50,
                      ),
                      if (dish.labelName.isNotEmpty)
                        Chip(
                          label: Text(dish.labelName),
                          visualDensity: VisualDensity.compact,
                          backgroundColor: Colors.green.shade50,
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    dish.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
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
      height: 170,
      width: double.infinity,
      color: Colors.orange.shade50,
      child: Icon(
        Icons.fastfood_rounded,
        size: 56,
        color: Colors.deepOrange.shade300,
      ),
    );
  }
}