import 'package:flutter/material.dart';

class InfoTape extends StatelessWidget {
  final Icon icon;
  final Text text;
  const InfoTape({required this.icon, required this.text, super.key});

  @override
  Widget build(BuildContext context) {
    return Row(children: [icon, text]);
  }
}
