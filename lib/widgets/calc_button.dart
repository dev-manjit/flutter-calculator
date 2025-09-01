import 'package:flutter/material.dart';
import '../color.dart';
import '../constants.dart';

enum CalcButtonType { normal, operator, special }

class CalcButton extends StatelessWidget {
  final CalcKey calcKey; // can be Operators or Numeric
  final void Function(CalcKey) onTap;
  final CalcButtonType type;


  const CalcButton({
    super.key,
    required this.calcKey,
    required this.onTap,
    this.type = CalcButtonType.normal,
  });



  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color txtColor;

    switch (type) {
      case CalcButtonType.operator:
        bgColor = operatorColor;
        txtColor = orangeColor;
        break;
      case CalcButtonType.special:
        bgColor = orangeColor;
        txtColor = Colors.white;
        break;
      case CalcButtonType.normal:
      default:
        bgColor = buttonColor;
        txtColor = displayColor;
    }

    return Expanded(
      child: Container(
        margin: cbMargin,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: cbBorderRadius,
            ),
            padding: cbPadding,
            backgroundColor: bgColor,
          ),
          onPressed: () => onTap(calcKey),
          child: Text(
            calcKey.label, // display string from enum
            style: TextStyle(
              fontSize: cbFontSize,
              color: txtColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
