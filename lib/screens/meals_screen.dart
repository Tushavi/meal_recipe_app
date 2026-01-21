import 'package:flutter/material.dart';
import 'package:meal_recipe_app/data/meals.dart';
import 'package:meal_recipe_app/models/meals_model.dart';
import 'package:meal_recipe_app/screens/meal_details_screen.dart';
import 'package:meal_recipe_app/widgets/info_tape.dart';

class MealsScreen extends StatelessWidget {
  final String categoryTitle;
  final String categoryID;
  const MealsScreen({
    required this.categoryTitle,
    required this.categoryID,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    List<MealsModel> filteredListOfMeals = mealsList.where((meal) {
      return meal.category.contains(categoryID);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          categoryTitle,
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.w300),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: ListView.builder(
        itemCount: filteredListOfMeals.length,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      MealDetailsScreen(meal: filteredListOfMeals[index]),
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
                    tag: filteredListOfMeals[index].id,
                    child: Image.network(
                      filteredListOfMeals[index].imageURL,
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
                            filteredListOfMeals[index].title,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              fontSize: 28,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              InfoTape(
                                icon: Icon(Icons.timer, color: Colors.white),
                                text: Text(
                                  filteredListOfMeals[index].duration
                                      .toString(),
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
                                  filteredListOfMeals[index].complexity.name,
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
                                  filteredListOfMeals[index].affordability.name,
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
      ),
    );
  }
}

// ListView.builder(
//         itemCount: filteredListOfMeals.length,
//         itemBuilder: (context, index) {
//           return ListTile(
//             leading: Image.network(filteredListOfMeals[index].imageURL),
//             title: Text(filteredListOfMeals[index].title),
//             subtitle: Text(
//               filteredListOfMeals[index].duration.toString() + " minutes",
//             ),
//           );
//         },
//       ),

// return Container(
//   color: Colors.teal,
//   child: Text(
//     filteredListOfMeals[index].title,
//     style: TextStyle(color: Colors.amber),
//   ),
// );
