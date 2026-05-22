import 'package:flutter/material.dart';
import 'package:recipe_finder_app/data/models/meal.dart';

class MealDetailHeader extends StatelessWidget {
  final Meal meal;
  const MealDetailHeader({required this.meal, super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Meal image
        Image.network(
          meal.thumbnail,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(
            color: Colors.grey[300],
            child: const Icon(Icons.restaurant, size: 60, color: Colors.grey),
          ),
        ),
        // Gradient overlay
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                Colors.black.withOpacity(0.5),
              ],
            ),
          ),
        ),
      ],
    );
  }
}