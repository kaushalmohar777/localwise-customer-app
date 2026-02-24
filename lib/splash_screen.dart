import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:localwise/core/utils/app_images.dart';
import 'package:localwise/core/utils/app_colors.dart';
import 'package:localwise/core/constants/size_config.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: MyGradients.splashGradient,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
           Image.asset(
            Images.logo,
              width: 90,
            ),
            const SizedBox(height: 20),
            const Text(
              "LocalWise",
              style: TextStyle(
                fontSize: 26,
                fontFamily: 'Urbanist',
                fontWeight: FontWeight.bold,
                color: MyColors.whiteColor,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Discover Local. Support Local.",
              style: TextStyle(
                fontSize: 14,
                fontFamily: 'Urbanist',
                color: MyColors.whiteColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
