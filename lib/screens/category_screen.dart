import 'package:flutter/material.dart';
import 'package:meal_recipe_app/data/categories.dart';
import 'package:meal_recipe_app/screens/meals_screen.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Category"),
        backgroundColor: Colors.black87,
        foregroundColor: Colors.white70,
      ),
      backgroundColor: Colors.black87,
      body: GridView(
        padding: EdgeInsets.symmetric(vertical: 24, horizontal: 20),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
        ),
        children: List.generate(categoryList.length, (index) {
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MealsScreen(
                    categoryTitle: categoryList[index].name,
                    categoryID: categoryList[index].id,
                  ),
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: categoryList[index].gradient,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                categoryList[index].name,
                style: TextStyle(color: Colors.white, fontSize: 22),
              ),
            ),
          );
        }),
      ),
    );
  }
}
