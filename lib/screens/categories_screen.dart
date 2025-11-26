import 'package:flutter/material.dart';
import '../models/category.dart';
import '../services/api_service.dart';
import '../widgets/category_grid_layout.dart';

class CategoriesScreen extends StatefulWidget {
  final String title;

  const CategoriesScreen({super.key, required this.title});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final ApiService apiService = ApiService();
  final TextEditingController searchController = TextEditingController();

  List<Category> allCategories = [];
  List<Category> visibleCategories = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadCategories();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<void> loadCategories() async {
    final categories = await apiService.fetchCategories();
    setState(() {
      allCategories = categories;
      visibleCategories = categories;
      isLoading = false;
    });
  }

  void updateCategoryFilter(String query) {
    final text = query.trim().toLowerCase();

    if (text.isEmpty) {
      setState(() => visibleCategories = allCategories);
      return;
    }

    setState(() {
      visibleCategories = allCategories
          .where((cat) => cat.name.toLowerCase().contains(text))
          .toList();
    });
  }

  Future<void> openRandomMeal() async {
    final meal = await apiService.fetchRandomMeal();
    if (!mounted) return;

    Navigator.pushNamed(
      context,
      '/mealDetails',
      arguments: meal,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.teal,
        actions: [
          IconButton(
            onPressed: openRandomMeal,
            icon: const Icon(Icons.casino),
            tooltip: 'Random recipe',
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: 'Search category...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onChanged: updateCategoryFilter,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: CategoriesGrid(items: visibleCategories),
            ),
          ),
        ],
      ),
    );
  }
}