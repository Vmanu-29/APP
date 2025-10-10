import 'package:flutter/material.dart';
import '../models/meal.dart';

class MealTile extends StatelWidget {
  final Meal meal;
  final VoidCallback onTap;
  const MealTile({super.key, required this.meal, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: meal.thumbnail.isNotEmpty
       ? Image.network(meal.thumbnail, width: 56, height: 56, fit: BoxFit.cover)
       : const SizedBox(width: 56, height: 56),
      tittle: Text(meal.name),
      subtitle: text(meal.category.isNotEmpty ? meal.category : 'Receta'),
      onTap: onTap,
    );
  }
}
