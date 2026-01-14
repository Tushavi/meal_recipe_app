import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meal_recipe_app/models/meals_model.dart';
import 'package:meal_recipe_app/providers/favorites_provider.dart';
import 'package:meal_recipe_app/widgets/favorite_toggle_snack_bar.dart';

class MealDetailsScreen extends ConsumerWidget {
  final MealsModel meal;
  const MealDetailsScreen({required this.meal, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<MealsModel> favMealsList = ref.watch(favoritesProvider);
    final bool isFav = favMealsList.contains(meal);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          meal.title,
          style: TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              ref.read(favoritesProvider.notifier).toggleMealFavStatus(meal);
              FavoriteToggleSnackBar(context: context, wasFav: isFav);
            },
            icon: isFav
                ? Icon(Icons.favorite, color: Colors.red)
                : Icon(Icons.favorite_border),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Image.network(
                meal.imageURL,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              SizedBox(height: 16),
              Text(
                "Ingredients",
                style: TextStyle(
                  color: Colors.redAccent,
                  fontWeight: FontWeight.w400,
                  fontSize: 24,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 12),
              ...meal.ingredients.map(
                (ingredient) => Text(
                  ingredient,
                  style: TextStyle(color: Colors.white, fontSize: 18),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 16),
              Text(
                "Steps",
                style: TextStyle(
                  color: Colors.redAccent,
                  fontWeight: FontWeight.w400,
                  fontSize: 24,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 12),
              ...meal.steps.map(
                (step) => Text(
                  step,
                  style: TextStyle(color: Colors.white, fontSize: 18),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 36),
            ],
          ),
        ),
      ),
    );
  }
}
