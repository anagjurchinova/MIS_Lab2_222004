import 'package:flutter/material.dart';
import '../models/meal_info.dart';
import '../screens/categories_screen.dart';
import '../screens/meal_details_screen.dart';
import '../screens/meals_screen.dart';
import '../models/category.dart';

void main() {
  runApp(const MealsApp());
}

class MealsApp extends StatelessWidget {
  const MealsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meals App',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      onGenerateRoute: (settings) {
        if (settings.name == '/') {
          return MaterialPageRoute(
            builder: (_) => const CategoriesScreen(title: 'Categories'),
          );
        }

        if (settings.name == '/meals') {
          final category = settings.arguments as Category;
          return MaterialPageRoute(
            builder: (_) => MealsByCategoryScreen(categoryName: category.name),
          );
        }

        if (settings.name == '/mealDetails') {
          final meal = settings.arguments as Meal;
          return MaterialPageRoute(
            builder: (_) => MealDetailsPage(meal: meal),
          );
        }

        return null;
      },
    );
  }
}