import 'package:flutter/material.dart';
import 'package:recipe_finder_app/data/models/category.dart';

class CategoryChip extends StatelessWidget {
  final MealCategory category;

  const CategoryChip({required this.category, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8),
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage(category.thumbnail),
          ),
          const SizedBox(height: 4),
          Text(category.name, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}