import 'package:floor/floor.dart';
import 'favourite_meal.dart';

@dao
abstract class MealDao {
  // ← must match exactly
  @Query('SELECT * FROM FavouriteMeal')
  Future<List<FavouriteMeal>> getAllFavourites();

  @insert
  Future<void> insertFavourite(FavouriteMeal meal);

  @Query('DELETE FROM FavouriteMeal WHERE id = :id')
  Future<void> deleteFavourite(String id);

  @Query('SELECT * FROM FavouriteMeal WHERE id = :id')
  Future<FavouriteMeal?> getFavouriteById(String id);
  @Query('SELECT * FROM FavouriteMeal')
  Stream<List<FavouriteMeal>> watchAllFavourites();
}
