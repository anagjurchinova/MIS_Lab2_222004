class Meal {
  final String id;
  final String title;
  final String imageUrl;

  final String? instructions;
  final List<String>? ingredients;
  final String? youtubeUrl;

  Meal({
    required this.id,
    required this.title,
    required this.imageUrl,
    this.instructions,
    this.ingredients,
    this.youtubeUrl,
  });

  factory Meal.fromSummaryJson(Map<String, dynamic> json) {
    return Meal(
      id: json['idMeal'] ?? '',
      title: json['strMeal'] ?? '',
      imageUrl: json['strMealThumb'] ?? '',
    );
  }

  factory Meal.fromDetailJson(Map<String, dynamic> json) {
    List<String> listOfIngredients = [];

    for (int i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i'];
      final measure = json['strMeasure$i'];

      if (ingredient != null &&
          ingredient is String &&
          ingredient.trim().isNotEmpty) {
        listOfIngredients.add("$ingredient - ${measure ?? ''}");
      }
    }

    return Meal(
      id: json['idMeal'] ?? '',
      title: json['strMeal'] ?? '',
      imageUrl: json['strMealThumb'] ?? '',
      instructions: json['strInstructions'],
      ingredients: listOfIngredients,
      youtubeUrl: json['strYoutube'],
    );
  }
}