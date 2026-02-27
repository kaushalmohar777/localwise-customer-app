import 'package:flutter/material.dart';
import 'package:localwise/core/utils/app_images.dart';
import 'package:localwise/core/utils/app_colors.dart';
import 'package:localwise/core/constants/size_config.dart';
import 'package:localwise/features/presentation/onboarding/onboarding_one.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  SplashScreenState createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // 3 second ka delay
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const OnboardingScreen()),
      );
    });
  }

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