import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meal_recipe_app/models/meals_model.dart';
import 'package:meal_recipe_app/providers/favorites_provider.dart';

import '../widgets/info_tape.dart';
import 'meal_details_screen.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<MealsModel> favMealsList = ref.watch(favoritesProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Favorite Meals',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.w300),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: favMealsList.isNotEmpty
          ? ListView.builder(
              itemCount: favMealsList.length,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            MealDetailsScreen(meal: favMealsList[index]),
                      ),
                    );
                  },
                  child: Card(
                    margin: EdgeInsets.all(6),
                    elevation: 2,
                    clipBehavior: Clip.hardEdge,
                    child: Stack(
                      children: [
                        Hero(
                          tag: favMealsList[index].id,
                          child: Image.network(
                            favMealsList[index].imageURL,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: 6,
                              horizontal: 24,
                            ),
                            color: Colors.black54,
                            child: Column(
                              children: [
                                Text(
                                  favMealsList[index].title,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                    fontSize: 28,
                                  ),
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    InfoTape(
                                      icon: Icon(
                                        Icons.timer,
                                        color: Colors.white,
                                      ),
                                      text: Text(
                                        favMealsList[index].duration.toString(),
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
                                          fontSize: 20,
                                        ),
                                      ),
                                    ),
                                    InfoTape(
                                      icon: Icon(
                                        Icons.recycling_outlined,
                                        color: Colors.white,
                                      ),
                                      text: Text(
                                        favMealsList[index].complexity.name,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
                                          fontSize: 20,
                                        ),
                                      ),
                                    ),
                                    InfoTape(
                                      icon: Icon(
                                        Icons.monetization_on,
                                        color: Colors.white,
                                      ),
                                      text: Text(
                                        favMealsList[index].affordability.name,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
                                          fontSize: 20,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            )
          : Center(
              child: Text(
                "No favorite meals",
                style: TextStyle(color: Colors.white, fontSize: 28),
              ),
            ),
    );
  }
}
