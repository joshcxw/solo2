import 'package:flutter/material.dart';

final List<Color> backgroundColors = [
  Colors.white,
  Colors.blueGrey,
  Colors.deepPurple,
  Colors.teal,
  Colors.orange,
];

Color getContrastingTextColor(Color backgroundColor) {
  return backgroundColor.computeLuminance() > 0.5
      ? Colors.black
      : Colors.white;
}