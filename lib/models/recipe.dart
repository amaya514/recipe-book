class Recipe {
  final String id;
  final String title;
  final String thumbnail;
  final String category;
  final String instructions;

  Recipe({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.category,
    required this.instructions,
  });

  // This factory method converts the raw API JSON map into a Recipe object
  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['idMeal'] ?? '',
      title: json['strMeal'] ?? '',
      thumbnail: json['strMealThumb'] ?? '',
      category: json['strCategory'] ?? '',
      instructions: json['strInstructions'] ?? '',
    );
  }
}
