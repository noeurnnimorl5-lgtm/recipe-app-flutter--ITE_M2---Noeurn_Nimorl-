import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recipe_finder_app/data/local/app_database.dart';
import 'package:recipe_finder_app/data/local/favourite_meal.dart';

// Database provider
final databaseProvider = FutureProvider<AppDatabase>((ref) async {
  return await $FloorAppDatabase.databaseBuilder('app_database.db').build();
});


final favouritesStreamProvider = StreamProvider<List<FavouriteMeal>>((ref) async* {
  final db = await ref.watch(databaseProvider.future);
  yield* db.mealDao.watchAllFavourites();
});

class FavouriteNotifier extends StateNotifier<AsyncValue<List<FavouriteMeal>>> {
  final AppDatabase? db;

  FavouriteNotifier(this.db) : super(const AsyncLoading()) {
    _load();
  }

  FavouriteNotifier._loading()
      : db = null,
        super(const AsyncLoading());

  Future<void> _load() async {
    if (db == null) return;
    state = AsyncData(await db!.mealDao.getAllFavourites());
  }

  Future<void> toggle(FavouriteMeal meal) async {
    if (db == null) return;
    final existing = await db!.mealDao.getFavouriteById(meal.id);
    if (existing != null) {
      await db!.mealDao.deleteFavourite(meal.id);
    } else {
      await db!.mealDao.insertFavourite(meal);
    }
    await _load(); 
  }

  Future<bool> isFavourite(String id) async {
    if (db == null) return false;
    final result = await db!.mealDao.getFavouriteById(id);
    return result != null;
  }
}

final favouriteNotifierProvider =
    StateNotifierProvider<FavouriteNotifier, AsyncValue<List<FavouriteMeal>>>(
        (ref) {
  final db = ref.watch(databaseProvider);
  return db.when(
    data: (database) => FavouriteNotifier(database),
    loading: () => FavouriteNotifier._loading(),
    error: (e, _) => throw e,
  );
});