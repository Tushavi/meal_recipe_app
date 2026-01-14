import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart'
    show Colors, LinearGradient, RadialGradient, Alignment;
import 'package:meal_recipe_app/models/category_model.dart';

List<CategoryModel> categoryList = [
  CategoryModel(
    id: "c1",
    name: "South Indian",
    // color1: Colors.purple,
    // color2: Colors.green,
    gradient: LinearGradient(
      colors: [Colors.purple, Colors.green],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  ),
  CategoryModel(
    id: "c2",
    name: "North Indian",
    // color1: Colors.orange,
    // color2: Colors.blue,
    gradient: LinearGradient(
      colors: [Colors.orange, Colors.blue],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  ),
  CategoryModel(
    id: "c3",
    name: "Italian",
    // color1: Colors.red,
    // color2: Colors.green,
    gradient: LinearGradient(
      colors: [Colors.green, Colors.white70, Colors.red],
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    ),
  ),
  CategoryModel(
    id: "c4",
    name: "Chinese",
    // color1: Colors.red,
    // color2: Colors.yellow,
    gradient: RadialGradient(colors: [Colors.yellow, Colors.red]),
  ),
  CategoryModel(
    id: "c5",
    name: "Japanese",
    // color1: Colors.white,
    // color2: Colors.red,
    gradient: RadialGradient(colors: [Colors.red, Colors.white70]),
  ),
  CategoryModel(
    id: "c6",
    name: "French",
    // color1: Colors.yellow,
    // color2: Colors.green,
    gradient: LinearGradient(
      colors: [Colors.red, Colors.white70, Colors.blue],
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    ),
  ),
  CategoryModel(
    id: "c7",
    name: "Maharashtrian",
    // color1: Colors.purple,
    // color2: Colors.blue,
    gradient: LinearGradient(
      colors: [Colors.orange, Colors.purple],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    ),
  ),
  CategoryModel(
    id: "c8",
    name: "Rajasthani",
    // color1: Colors.brown,
    // color2: Colors.yellow,
    gradient: LinearGradient(
      colors: [Colors.yellow, Colors.brown],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    ),
  ),
];
