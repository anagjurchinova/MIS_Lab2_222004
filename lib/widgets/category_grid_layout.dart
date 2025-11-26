import 'package:flutter/material.dart';
import '../models/category.dart';
import '../widgets/category_card.dart';

class CategoriesGrid extends StatelessWidget {
  final List<Category> items;

  const CategoriesGrid({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.only(top: 4),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 0.78,
      ),
      itemBuilder: (context, index) {
        final category = items[index];
        return CategoryCard(category: category);
      },
    );
  }
}