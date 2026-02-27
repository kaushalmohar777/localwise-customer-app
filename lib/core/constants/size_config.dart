import 'package:flutter/material.dart';

class SizeConfig {
  static late MediaQueryData _mediaQueryData;
  static late double screenWidth;
  static late double screenHeight;

  static late double blockSizeHorizontal;
  static late double blockSizeVertical;

  static late double textMultiplier;

  void init(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
    screenWidth = _mediaQueryData.size.width;
    screenHeight = _mediaQueryData.size.height;

    blockSizeHorizontal = screenWidth / 100;
    blockSizeVertical = screenHeight / 100;

    textMultiplier = blockSizeHorizontal;
  }

  static double w(double val) => blockSizeHorizontal * val;
  static double h(double val) => blockSizeVertical * val;
  static double sp(double val) => textMultiplier * val;

  /// 🔥 ADD THIS (for radius scaling)
  static double r(double val) => blockSizeHorizontal * val;
}

/// ---------------- SIZE EXTENSIONS ----------------

extension SizeExtension on num {
  double get w => SizeConfig.w(toDouble());
  double get h => SizeConfig.h(toDouble());
  double get sp => SizeConfig.sp(toDouble());
  double get r => SizeConfig.r(toDouble()); // 👈 FIX
}

/// ---------------- SPACING EXTENSIONS ----------------

extension SpacingExtension on num {
  SizedBox get heightBox => SizedBox(height: toDouble().h);
  SizedBox get widthBox => SizedBox(width: toDouble().w);
}