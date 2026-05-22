import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:recipe_finder_app/providers/favourite_provider.dart';
import 'package:recipe_finder_app/ui/widgets/bottom_nav.dart';

class FavouritesScreen extends ConsumerWidget {
  const FavouritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favourites = ref.watch(favouritesStreamProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('❤️ Favourites')),
      bottomNavigationBar: const AppBottomNav(index: 2),
      body: favourites.when(
        data: (list) => list.isEmpty
            ? const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.favorite_border, size: 64, color: Colors.grey),
                    SizedBox(height: 16),
                    Text('No favourites yet!', style: TextStyle(color: Colors.grey)),
                    Text('Tap ❤️ on any meal to save it.'),
                  ],
                ),
              )
            : ListView.builder(
                itemCount: list.length,
                itemBuilder: (_, i) {
                  final meal = list[i];
                  return ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        meal.thumbnail,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(meal.name),
                    subtitle: Text(meal.category),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        ref.read(favouriteNotifierProvider.notifier).toggle(meal);
                      },
                    ),
                    onTap: () => context.push('/meal/${meal.id}'),
                  );
                },
              ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }
}