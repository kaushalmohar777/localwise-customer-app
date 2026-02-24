import 'package:flutter/material.dart';

class SizeConfig {
  static late MediaQueryData _mediaQueryData;
  static late double screenWidth;
  static late double screenHeight;

  static late double widthMultiplier;
  static late double heightMultiplier;
  static late double textMultiplier;

  void init(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
    screenWidth = _mediaQueryData.size.width;
    screenHeight = _mediaQueryData.size.height;

    widthMultiplier = screenWidth / 100;
    heightMultiplier = screenHeight / 100;
    textMultiplier = screenWidth / 100;

  }
}
