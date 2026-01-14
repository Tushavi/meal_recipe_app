import 'package:flutter/material.dart';

class FavoriteToggleSnackBar {
  final bool wasFav;
  final BuildContext context;
  FavoriteToggleSnackBar({required this.context, required this.wasFav}) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(wasFav ? "Removed from favorites" : "Added to favorites"),
      ),
    );
  }
}
