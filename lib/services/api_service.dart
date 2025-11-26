import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal_info.dart';

class ApiService {
  final String baseUrl = "https://www.themealdb.com/api/json/v1/1";

  Future<List<Category>> fetchCategories() async {
    final url = Uri.parse("$baseUrl/categories.php");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      final List list = body['categories'];

      return list.map((item) => Category.fromJson(item)).toList();
    } else {
      throw Exception("Failed to load categories");
    }
  }

  Future<List<Meal>> fetchMealsByCategory(String categoryName) async {
    final url = Uri.parse("$baseUrl/filter.php?c=$categoryName");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      final List list = body['meals'];

      return list.map((meal) => Meal.fromSummaryJson(meal)).toList();
    } else {
      throw Exception("Failed to load meals by category");
    }
  }

  Future<Meal> fetchMealDetails(String id) async {
    final url = Uri.parse("$baseUrl/lookup.php?i=$id");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      final mealJson = body['meals'][0];

      return Meal.fromDetailJson(mealJson);
    } else {
      throw Exception("Failed to load meal details");
    }
  }

  Future<Meal> fetchRandomMeal() async {
    final url = Uri.parse("$baseUrl/random.php");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      final mealJson = body['meals'][0];

      return Meal.fromDetailJson(mealJson);
    } else {
      throw Exception("Unable to load random meal");
    }
  }
}
