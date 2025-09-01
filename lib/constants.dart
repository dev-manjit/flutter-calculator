import 'package:flutter/material.dart';
enum CalcKey {
  ac("AC"), back("<"), div("/"), mul("x"), sub("-"), add("+"), eq("="), percent("%"),dot("."), zero("0"), one("1"), two("2"), three("3"), four("4"), five("5"),six("6"), seven("7"), eight("8"), nine("9"), empty("");
  final String label;
  const CalcKey(this.label);
  String get value => label;
}

//Calc_button
final cbMargin = EdgeInsets.all(8);
final cbPadding = EdgeInsets.all(12);
double cbFontSize= 18;
final cbBorderRadius = BorderRadius.circular(12);
//Calc_Text
double ctInpFontSize = 48;
double ctOutFontSize = 34;
//main
double inpBoxHeight = 20;
double outBoxHeight = 30;