
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/remote/meal_api.dart';
import '../data/models/meal.dart';

final mealApiProvider = Provider((_) => MealApi());

final mealsProvider = FutureProvider<List<Meal>>((ref) {
  return ref.read(mealApiProvider).getMeals();
});

final randomMealProvider = FutureProvider<Meal>((ref) {
  return ref.read(mealApiProvider).getRandomMeal();
});

final mealsByCategoryProvider = FutureProvider.family<List<Meal>, String>((ref, category) {
 return ref.read(mealApiProvider).getMealByCategory(category);
});