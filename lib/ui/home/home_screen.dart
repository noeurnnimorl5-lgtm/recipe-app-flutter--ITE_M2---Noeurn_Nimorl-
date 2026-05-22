import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recipe_finder_app/providers/category_provider.dart';
import 'package:recipe_finder_app/providers/meal_provider.dart';
import 'package:recipe_finder_app/ui/home/widgets/category_card.dart';
import 'package:recipe_finder_app/ui/home/widgets/meal_grid_card.dart';
import 'package:recipe_finder_app/ui/home/widgets/random_pick_banner.dart';
import 'package:recipe_finder_app/ui/widgets/bottom_nav.dart';
import 'package:recipe_finder_app/ui/widgets/shimmer_card.dart';



class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final meals = ref.watch(mealsProvider);
    final random = ref.watch(randomMealProvider);
    final categories = ref.watch(categoriesProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F5F0),
      body: CustomScrollView(
        slivers: [
          _buildAppBar(),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Random Pick
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                  child: random.when(
                    data: (meal) => RandomPickBanner(meal: meal), // ← no _
                    loading: () => const ShimmerCard(),
                    error: (e, _) => Text('Error: $e'),
                  ),
                ),
                const SizedBox(height: 28),

                // Categories
                const _SectionTitle(title: 'Categories'),
                const SizedBox(height: 14),
                categories.when(
                  data: (cats) => SizedBox(
                    height: 90,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: cats.length,
                      itemBuilder: (_, i) => CategoryCard( // ← no _
                        name: cats[i].name,
                        thumbnail: cats[i].thumbnail,
                      ),
                    ),
                  ),
                  loading: () => const Center(
                    child: CircularProgressIndicator(color: Color(0xFFE94560)),
                  ),
                  error: (e, _) => Text('$e'),
                ),
                const SizedBox(height: 28),

                // Popular Meals
                const _SectionTitle(title: 'Popular Meals'),
                const SizedBox(height: 14),
                meals.when(
                  data: (list) => GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.75,
                    ),
                    itemCount: list.length,
                    itemBuilder: (_, i) => MealGridCard(meal: list[i]), // ← no _
                  ),
                  loading: () => const Center(
                    child: Padding(
                      padding: EdgeInsets.all(40),
                      child: CircularProgressIndicator(color: Color(0xFFE94560)),
                    ),
                  ),
                  error: (e, _) => Text('$e'),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: const AppBottomNav(index: 0),
    );
  }

  SliverAppBar _buildAppBar() {
    return SliverAppBar(
      expandedHeight: 120,
      floating: true,
      snap: true,
      backgroundColor: const Color(0xFFF8F5F0),
      elevation: 0,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          color: const Color(0xFFF8F5F0),
          padding: const EdgeInsets.fromLTRB(20, 50, 20, 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Hello, Chef 👋',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[500],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'What to cook today?',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1A1A2E),
                      letterSpacing: -0.5,
                    ),
                  ),
                ],
              ),
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFE94560), Color(0xFFFF6B35)],
                  ),
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFE94560).withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.restaurant_menu,
                  color: Colors.white,
                  size: 22,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w800,
          color: Color(0xFF1A1A2E),
        ),
      ),
    );
  }
}