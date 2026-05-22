import 'dart:async';
import 'package:floor/floor.dart';
import 'package:recipe_finder_app/data/local/favourite_meal.dart';
import 'package:recipe_finder_app/data/local/meal_dao.dart';
import 'package:sqflite/sqflite.dart' as sqflite;

part 'app_database.g.dart';

@Database(version: 1, entities: [FavouriteMeal])
abstract class AppDatabase extends FloorDatabase {
  MealDao get mealDao;  
}