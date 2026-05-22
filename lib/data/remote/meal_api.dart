import 'package:dio/dio.dart';
import 'package:recipe_finder_app/core/dio_client.dart';
import 'package:recipe_finder_app/data/models/meal.dart';

class MealApi {
  final Dio _dio = DioClient.instance;
  Future<List<Meal>> getMeals() async {
  final res = await _dio.get('/meals');
  print('First meal: ${res.data[0]}');
  return (res.data as List).map((e) => Meal.fromJson(e)).toList();
}

  Future<Meal> getRandomMeal() async {
    final res = await _dio.get('/meals');
    final list = res.data as List;
    list.shuffle();
    return Meal.fromJson(list.first);
  }

  Future<List<Meal>> getMealByCategory(String category) async {
  final res = await _dio.get(
    '/meals',
    queryParameters: {'category': category}, 
  );
  return (res.data as List).map((e) => Meal.fromJson(e)).toList();
}
}
