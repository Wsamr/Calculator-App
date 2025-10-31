import 'package:calculator_ui_and_logic/screen/calculator_ui_and_logic.dart';
import 'package:flutter/material.dart';

import 'dart:math';

void main() {
  // String exp = "(3+5)*2-(10/2)+7";
  // final regex = RegExp(r'(\d+(\.\d+)?|[+\-*/()])');
  // final tokens = regex.allMatches(exp).map((m) => m.group(0)!).toList();
  // print(tokens);
  runApp(const CalculatorApp());
}

cal(String text) {}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorUiAndLogic(),
    );
  }
}
