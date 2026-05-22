
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/remote/category_api.dart';
import '../data/models/category.dart';

final categoryApiProvider = Provider((_) => CategoryApi());

final categoriesProvider = FutureProvider<List<MealCategory>>((ref) {
  return ref.read(categoryApiProvider).getCategories();
});