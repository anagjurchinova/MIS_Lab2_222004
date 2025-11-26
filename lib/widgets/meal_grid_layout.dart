import 'package:flutter/material.dart';
import '../models/meal_info.dart';
import '../widgets/meal_card.dart';

class MealGridLayout extends StatelessWidget {
  final List<Meal> items;

  const MealGridLayout({super.key, required this.items});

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
        final meal = items[index];
        return MealCard(meal: meal);
      },
    );
  }
}