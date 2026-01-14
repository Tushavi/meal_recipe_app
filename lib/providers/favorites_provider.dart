import 'package:flutter_riverpod/legacy.dart';
import 'package:meal_recipe_app/models/meals_model.dart';

class FavoritesNotifier extends StateNotifier<List<MealsModel>> {
  FavoritesNotifier() : super([]);

  bool toggleMealFavStatus(MealsModel meal) {
    bool isFav = state.contains(meal);
    if (isFav) {
      state = state.where((m) => meal.id != m.id).toList();
      return false;
    } else {
      state = [...state, meal];
      return true;
    }
  }
}

final StateNotifierProvider<FavoritesNotifier, List<MealsModel>>
favoritesProvider = StateNotifierProvider<FavoritesNotifier, List<MealsModel>>((
  ref,
) {
  return FavoritesNotifier();
});
