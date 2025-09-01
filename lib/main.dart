import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';
import 'widgets/calc_button.dart';
import 'widgets/calc_text.dart';
import 'color.dart';
import 'constants.dart';


void main() {
  runApp(MaterialApp(home: CalculatorApp()));
}

class CalculatorApp extends StatefulWidget {
  const CalculatorApp({super.key});

  @override
  State<CalculatorApp> createState() => CalculatorAppState();
}

class CalculatorAppState extends State<CalculatorApp> {
  // Variables
  double firstNum = 0.0;
  double secondNum = 0.0;
  var input = "";
  var output = "";
  var operation = "";
  var hideInput = false;
  var outputSize = 3.0;

  onButtonClick(calcKey) {

   switch (calcKey) {
    case CalcKey.ac:
      input = "";
      output = "";
      break;
    case CalcKey.back:
      if (input.isNotEmpty) {
        input = input.substring(0, input.length - 1);
      }
    case CalcKey.eq:
      if (input.isNotEmpty) {
        var userInput = input.replaceAll("x", "*");
        // ignore: deprecated_member_use
        Expression expression = Parser().parse(userInput);
        var finalValue = expression.evaluate(EvaluationType.REAL, ContextModel());
        output = finalValue.toString();
        if (output.endsWith(".0")) {
          output = output.substring(0, output.length - 2);
        }
        input = output;
        hideInput = true;
        outputSize = 52;
      }
      break; 
    default:   
      input = input + calcKey.label;
      hideInput = false;
      outputSize = 34;
   }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Column(
        children: [
          // Input & Output area
          Expanded(
            child: Container(width: double.infinity,padding: const EdgeInsets.all(12),
            child: Column(mainAxisAlignment: MainAxisAlignment.end,crossAxisAlignment: CrossAxisAlignment.end,
            children: [
        CalcText(text: hideInput ? "" : input, type: CalcTextType.input),
        const SizedBox(height: 20),
        CalcText(text: output, type: CalcTextType.output),
        const SizedBox(height: 30),
      ],
              ),
            ),
          ),

          // Buttons area
                Row(
                  children: [
                    const SizedBox(height: 20),
                    CalcButton(calcKey: CalcKey.ac, type: CalcButtonType.operator, onTap: onButtonClick),
                    CalcButton(calcKey: CalcKey.back, type: CalcButtonType.operator, onTap: onButtonClick),
                    CalcButton(calcKey: CalcKey.div, type: CalcButtonType.operator, onTap: onButtonClick),
                  ],
                ),
                Row(
                  children: [
                    CalcButton(calcKey: CalcKey.seven, onTap: onButtonClick),
                    CalcButton(calcKey: CalcKey.eight, onTap: onButtonClick),
                    CalcButton(calcKey: CalcKey.nine, onTap: onButtonClick),
                    CalcButton(calcKey: CalcKey.mul, type: CalcButtonType.operator, onTap: onButtonClick),
                  ],
                ),
                Row(
                  children: [
                    CalcButton(calcKey: CalcKey.four, onTap: onButtonClick),
                    CalcButton(calcKey: CalcKey.five, onTap: onButtonClick),
                    CalcButton(calcKey: CalcKey.six, onTap: onButtonClick),
                    CalcButton(calcKey: CalcKey.sub, type: CalcButtonType.operator, onTap: onButtonClick),
                  ],
                ),
                Row(
                  children: [
                    CalcButton(calcKey: CalcKey.one, onTap: onButtonClick),
                    CalcButton(calcKey: CalcKey.two, onTap: onButtonClick),
                    CalcButton(calcKey: CalcKey.three, onTap: onButtonClick),
                    CalcButton(calcKey: CalcKey.add, type: CalcButtonType.operator, onTap: onButtonClick),
                  ],
                ),
                Row(
                  children: [
                    CalcButton(calcKey: CalcKey.percent, type: CalcButtonType.operator, onTap: onButtonClick),
                    CalcButton(calcKey: CalcKey.zero, onTap: onButtonClick),
                    CalcButton(calcKey: CalcKey.dot, onTap: onButtonClick),
                    CalcButton(calcKey: CalcKey.eq, type: CalcButtonType.special, onTap: onButtonClick),
                  ],
                ),

        ],
      ),
    );
  }
}
