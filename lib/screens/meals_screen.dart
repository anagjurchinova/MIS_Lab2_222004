import 'package:flutter/material.dart';
import '../models/meal_info.dart';
import '../services/api_service.dart';
import '../widgets/meal_grid_layout.dart';

class MealsByCategoryScreen extends StatefulWidget {
  final String categoryName;

  const MealsByCategoryScreen({super.key, required this.categoryName});

  @override
  State<MealsByCategoryScreen> createState() => _MealsByCategoryScreenState();
}

class _MealsByCategoryScreenState extends State<MealsByCategoryScreen> {
  final ApiService apiService = ApiService();

  List<Meal> allMeals = [];
  List<Meal> visibleMeals = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadMeals();
  }

  Future<void> loadMeals() async {
    final meals = await apiService.fetchMealsByCategory(widget.categoryName);
    setState(() {
      allMeals = meals;
      visibleMeals = meals;
      loading = false;
    });
  }

  void filterMeals(String query) {
    final text = query.trim().toLowerCase();
    if (text.isEmpty) {
      setState(() => visibleMeals = allMeals);
      return;
    }

    setState(() {
      visibleMeals =
          allMeals.where((meal) => meal.title.toLowerCase().contains(text)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.categoryName),
        backgroundColor: Colors.teal,
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search meal...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onChanged: filterMeals,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: MealGridLayout(items: visibleMeals),
            ),
          ),
        ],
      ),
    );
  }
}