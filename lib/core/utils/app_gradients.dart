import 'package:flutter/material.dart';

class AppGradients {
  static const LinearGradient mainGradient = LinearGradient(
    colors: [
      Color(0xff7F5AF0),
      Color(0xff2CB67D),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [
      Color(0xff7F5AF0),
      Color(0xff6246EA),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkGradient = LinearGradient(
    colors: [
      Color(0xff0f0c29),
      Color(0xff302b63),
      Color(0xff24243e),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
