import 'package:flutter/material.dart';

class AppColors {
  static const Color mainWhite = Color(0xFFFFFFFF);
  static const Color mainBlack = Color(0xFF000000);
  static const green = Color(0xFF74F953);
  static const red = Color(0xFFDC3838);
  static const Color orange = Color(0xFFFFA500);
  static const Color blue = Color(0xFF0000FF);
  static const Color yellow = Color(0xFFFFFF00);
  static const Color grey = Color(0xFF808080);
  static const Color purple = Color(0xFF800080);
  static const Color darkGrey = Color(0xFFA9A9A9);
  static const Color deepPurple = Color(0xFF673AB7);
  static const Color black54 = Color(0x8A000000);
  static const Color whitelight = Color(0xFFFFEBEE);
  static const Color amber = Color(0xFFFFC107);
  static const Color greyLight = Color(0xFFEEEEEE);
  static const Color teal = Color(0xFF009688);
  static const Color mainPurple = Color(0xFF8E6CEF);
  static const Color mainGrey = Color(0xFFF4F4F4);
  static const Color mainBlue = Color(0xFF00BFFF);

  static adaptiveTextColor(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? AppColors.mainWhite
      : AppColors.mainBlack;
}
