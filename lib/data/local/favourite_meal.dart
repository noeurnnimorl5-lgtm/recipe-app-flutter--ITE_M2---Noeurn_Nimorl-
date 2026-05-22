import 'package:floor/floor.dart';


@entity
class FavouriteMeal {
  @primaryKey
  final String id;
  final String name;
  final String thumbnail;
  final String category;
  FavouriteMeal({
    required this.id,
    required this.name,
    required this.thumbnail,
    required this.category,
  });
}
