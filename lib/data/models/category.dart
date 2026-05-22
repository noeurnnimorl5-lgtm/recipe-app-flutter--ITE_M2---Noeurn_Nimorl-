class MealCategory {
  final String id;
  final String name;
  final String thumbnail;
  final String description;

  MealCategory({
    required this.id,
    required this.name,
    required this.thumbnail,
    required this.description,
  });

  factory MealCategory.fromJson(Map<String, dynamic> json) => MealCategory(
    id: json['id']?.toString() ?? '',
    name: json['category']?.toString() ?? '',
    thumbnail:
        json['category_thumb']?.toString() ?? 
        json['thumbnail']?.toString() ??
        '',
    description: json['description']?.toString() ?? '',
  );
}
