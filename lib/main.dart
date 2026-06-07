import 'package:flutter/material.dart';
import 'utils/bmi_utils.dart';
import 'utils/color_utils.dart';
import 'screens/bmi_calculator.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: BmiCalculatorApp(),
  ));
}