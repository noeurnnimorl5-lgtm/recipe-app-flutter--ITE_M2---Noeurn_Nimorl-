class Meal {
  final String id;
  final String name;
  final String category;
  final String area;
  final String instructions;
  final String thumbnail;
  final String? youtubeUrl;
  final List<String> ingredients;

  Meal({
    required this.id,
    required this.name,
    required this.category,
    required this.area,
    required this.instructions,
    required this.thumbnail,
    this.youtubeUrl,
    required this.ingredients,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    List<String> ingredients = [];
    for (int i = 1; i <= 20; i++) {
      final ingredient = json['ingredient_$i'] ?? json['strIngredient$i'];
      final measure = json['measure_$i'] ?? json['strMeasure$i'];
      if (ingredient != null && ingredient.toString().trim().isNotEmpty) {
        ingredients.add('${measure ?? ''} $ingredient'.trim());
      }
    }

    return Meal(
      id: json['id']?.toString() ?? '',
      name: json['meal']?.toString() ?? '', 
      category:
          json['category']?.toString() ?? '', 
      area: json['area']?.toString() ?? '', 
      instructions: json['instructions']?.toString() ?? '',
      thumbnail:
          json['meal_thumb']?.toString() ??
          '',
      youtubeUrl: json['youtube']?.toString(), 
      ingredients: ingredients,
    );
  }
}
