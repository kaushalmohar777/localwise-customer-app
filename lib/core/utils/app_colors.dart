import 'package:flutter/material.dart';

class MyColors {
  static const Color whiteColor = Color(0xffFFFFFF);
  static const Color blackColor = Color(0xff000000);
  static const Color grayColor = Color(0xff6A7282);
  static const Color buttonTextColor = Color(0xffED604A);
  static const Color red = Color(0xffF44336);
  static const Color splashOrange = Color(0xFFFF7A5C);
  static const Color splashPink = Color(0xFFFF4E8B);
  static const Color green = Color(0xFF00A63E);
  static const Color bgColor = Color(0xFFFEEEEF);
}

class MyGradients {
  static const LinearGradient darkGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF252525),
      Color(0xFF000000),
    ],
  );

  static const LinearGradient splashGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      MyColors.splashOrange,
      MyColors.splashPink,
    ],
  );
}
