import 'dart:ui';

import 'package:flutter/material.dart' show Color, Gradient;

class CategoryModel {
  final String id;
  final String name;
  // final Color color1;
  // final Color color2;
  final Gradient gradient;

  const CategoryModel({
    required this.id,
    required this.name,
    // required this.color1,
    // required this.color2,
    required this.gradient,
  });
}
