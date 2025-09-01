import 'package:calculator/constants.dart';
import 'package:flutter/material.dart';
import '../color.dart'; // your displayColor

enum CalcTextType { input, output }

class CalcText extends StatelessWidget {
  final String text;
  final CalcTextType type;

  const CalcText({
    super.key,
    required this.text,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    double fontSize;
    Color color;

    switch (type) {
      case CalcTextType.input:
        fontSize = ctInpFontSize;
        color = displayColor;
        break;
      case CalcTextType.output:
        fontSize = ctOutFontSize; // you can still make it dynamic if needed
        color = displayColor;
        break;
    }

    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize,
        color: color,
        fontWeight: FontWeight.bold,
      ),
      textAlign: TextAlign.right,
    );
  }
}
