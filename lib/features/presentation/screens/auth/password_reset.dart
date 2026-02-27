import 'package:flutter/material.dart';
import 'package:localwise/core/utils/app_images.dart';
import 'package:localwise/core/widgets/custom_text_field.dart';
import 'package:localwise/core/utils/app_colors.dart';
import 'package:localwise/core/constants/size_config.dart';
import 'package:localwise/features/presentation/screens/auth/login_with_otp.dart';
import 'package:localwise/features/presentation/screens/auth/forgot_screen.dart';
import 'package:localwise/features/presentation/screens/auth/login_screen.dart';
class PasswordResetScreen extends StatelessWidget {
  const PasswordResetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
      body: SizedBox.expand(
        child: Stack(
          children: [
            /// 🔹 Background Image (FIXED)
            Positioned.fill(
              child: Image.asset(Images.ResetSuccessBg, fit: BoxFit.fitHeight),
            ),

            /// 🔹 Smooth Gradient Overlay
            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.transparent,
                      Color(0xFFE94B6E),
                      Color(0xFFD93A60),
                    ],
                    stops: [0.0, 0.0, 0.75, 1.0],
                  ),
                ),
              ),
            ),

           

            /// 🔹 Bottom Content
            Positioned(
              left: 24,
              right: 24,
              bottom: 50,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.25),
                      borderRadius: BorderRadius.circular(90),
                    ),
                    child: Image.asset(
                      Images.ResetIcon,

                    ),
                  ),

                  const SizedBox(height: 14),
                  /// Title
                  Text(
                    "Password Reset!",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 6.sp,
                      fontFamily: 'Urbanist',
                      fontWeight: FontWeight.w700,
                      height: 1.3,
                    ),
                  ),

                  const SizedBox(height: 14),

                  /// Subtitle
                  Text(
                    "Your password has been successfully reset.\nYou can now sign in with your new password.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color:MyColors.whiteColor,
                      fontSize: 3.8.sp,
                      fontFamily: 'Urbanist',
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 36),



                  /// Sign In Button
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFFD93A60),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        elevation: 0,
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const LoginScreen()),
                        );
                      },
                      child: Text(
                        "Back to Sign In",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 3.8.sp,
                          fontFamily: 'Urbanist',
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),


                ],
              ),
            ),
          ],
        ),
      ),
    );
  }


}