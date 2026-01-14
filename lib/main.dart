import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meal_recipe_app/recipes_app.dart';

void main() {
  runApp(ProviderScope(child: RecipeApp()));
}
