import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recipe_finder_app/data/local/favourite_meal.dart';
import 'package:recipe_finder_app/data/models/meal.dart';
import 'package:recipe_finder_app/providers/favourite_provider.dart';
import 'package:recipe_finder_app/providers/meal_provider.dart';
import 'package:recipe_finder_app/ui/meal_detail/widgets/meal_detail_header.dart';
import 'package:recipe_finder_app/ui/meal_detail/widgets/meal_ingredients_section.dart';
import 'package:recipe_finder_app/ui/meal_detail/widgets/meal_instructions_section.dart';

class MealDetailScreen extends ConsumerWidget {
  final String mealId;
  const MealDetailScreen({required this.mealId, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final meals = ref.watch(mealsProvider);

    return meals.when(
      data: (list) {
        final meal = list.firstWhere((m) => m.id == mealId);
        return _MealDetailView(meal: meal);
      },
      loading: () => const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: Color(0xFFE94560)),
        ),
      ),
      error: (e, _) => Scaffold(
        body: Center(child: Text('Error: $e')),
      ),
    );
  }
}

class _MealDetailView extends ConsumerWidget {
  final Meal meal;
  const _MealDetailView({required this.meal});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favouritesAsync = ref.watch(favouritesStreamProvider);

    final isFavourite = favouritesAsync.maybeWhen(
      data: (list) => list.any((f) => f.id == meal.id),
      orElse: () => false,
    );

    void toggleFavourite() {
      final favMeal = FavouriteMeal(
        id: meal.id,
        name: meal.name,
        thumbnail: meal.thumbnail,
        category: meal.category,
      );
      ref.read(favouriteNotifierProvider.notifier).toggle(favMeal);
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF8F5F0),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: const Color(0xFF1A1A2E),
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.4),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.arrow_back, color: Colors.white),
              ),
            ),
            actions: [
              GestureDetector(
                onTap: toggleFavourite,
                child: Container(
                  margin: const EdgeInsets.all(8),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.4),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isFavourite ? Icons.favorite : Icons.favorite_border,
                    color: isFavourite ? const Color(0xFFE94560) : Colors.white,
                    size: 22,
                  ),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: MealDetailHeader(meal: meal),
            ),
          ),

          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        meal.name,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF1A1A2E),
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          InfoBadge(
                            icon: Icons.category,
                            label: meal.category,
                            color: const Color(0xFFE94560),
                          ),
                          const SizedBox(width: 8),
                          InfoBadge(
                            icon: Icons.public,
                            label: meal.area,
                            color: const Color(0xFF0F3460),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 28),
                MealIngredientsSection(ingredients: meal.ingredients),
                const SizedBox(height: 28),
                MealInstructionsSection(instructions: meal.instructions),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class InfoBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const InfoBadge({
    required this.icon,
    required this.label,
    required this.color,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}