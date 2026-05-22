import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:recipe_finder_app/data/models/meal.dart';

class MealCard extends StatelessWidget {
  final Meal meal;
  final String? label;

  const MealCard({required this.meal, this.label, super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/meal/${meal.id}'),
      child: Card(
        margin: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (label != null)
              Padding(
                padding: const EdgeInsets.all(8),
                child: Text(label!, style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
            Image.network(meal.thumbnail, height: 180, width: double.infinity, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(meal.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Text('${meal.category} • ${meal.area}', style: const TextStyle(color: Colors.grey)),
            ),
          ],
        ),
      ),
    );
  }
}