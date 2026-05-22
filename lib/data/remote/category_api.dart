
import 'package:dio/dio.dart';
import 'package:recipe_finder_app/core/dio_client.dart';
import 'package:recipe_finder_app/data/models/category.dart';

class CategoryApi {
  final Dio _dio = DioClient.instance;

Future<List<MealCategory>> getCategories() async {
  final res = await _dio.get('/categories');
  print('First category: ${res.data[0]}'); 
  return (res.data as List).map((e) => MealCategory.fromJson(e)).toList();
}
}