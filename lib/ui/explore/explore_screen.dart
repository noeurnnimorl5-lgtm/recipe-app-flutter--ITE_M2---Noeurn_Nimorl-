import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recipe_finder_app/providers/category_provider.dart';
import 'package:recipe_finder_app/providers/meal_provider.dart';
import 'package:recipe_finder_app/ui/widgets/meal_card.dart';
import 'package:recipe_finder_app/ui/widgets/bottom_nav.dart';

class ExploreScreen extends ConsumerStatefulWidget {
  const ExploreScreen({super.key});

  @override
  ConsumerState<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends ConsumerState<ExploreScreen> {
  String? _selectedCategory;

  @override
  Widget build(BuildContext context) {
    final categories = ref.watch(categoriesProvider);
    final meals = _selectedCategory != null
        ? ref.watch(mealsByCategoryProvider(_selectedCategory!))
        : ref.watch(mealsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('🔍 Explore')),
      bottomNavigationBar: const AppBottomNav(index: 1),
      body: Column(
        children: [
          // Category filter chips
          categories.when(
            data: (cats) => SizedBox(
              height: 55,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                itemCount: cats.length,
                itemBuilder: (_, i) => GestureDetector(
                  onTap: () {
                    setState(() {
                      // ← use cats[i].name which maps to 'category' field
                      _selectedCategory = cats[i].name;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    child: Chip(
                      label: Text(cats[i].name), // ← shows category name
                      backgroundColor: _selectedCategory == cats[i].name
                          ? Colors.orange
                          : Colors.grey[200],
                    ),
                  ),
                ),
              ),
            ),
            loading: () => const LinearProgressIndicator(),
            error: (e, _) => Text('$e'),
          ),

          // Meal list
          Expanded(
            child: meals.when(
              data: (list) => list.isEmpty
                  ? const Center(child: Text('No meals found'))
                  : ListView.builder(
                      itemCount: list.length,
                      itemBuilder: (_, i) => MealCard(meal: list[i]),
                    ),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Error: $e')),
            ),
          ),
        ],
      ),
    );
  }
}