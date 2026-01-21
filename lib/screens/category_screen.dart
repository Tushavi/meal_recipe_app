import 'package:flutter/material.dart';
import 'package:meal_recipe_app/data/categories.dart';
import 'package:meal_recipe_app/screens/meals_screen.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 300),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Category"),
        backgroundColor: Colors.black87,
        foregroundColor: Colors.white70,
      ),
      backgroundColor: Colors.black87,
      body: AnimatedBuilder(
        animation: _animationController,
        child: GridView(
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
        builder: (BuildContext context, Widget? child) {
          return SlideTransition(
            position: Tween(
              begin: Offset(0.0, 0.5),
              end: Offset(0.0, 0.0),
            ).animate(_animationController),
            child: child,
          );
        },
      ),
    );
  }
}
