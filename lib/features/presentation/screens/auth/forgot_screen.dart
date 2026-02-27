import 'package:flutter/material.dart';
import 'package:localwise/core/constants/size_config.dart';
import 'package:localwise/core/utils/app_images.dart';
import 'package:localwise/core/utils/app_colors.dart';
import 'package:localwise/features/presentation/screens/auth/started_screen.dart';
import 'package:localwise/features/presentation/screens/auth/login_screen.dart';
import 'package:localwise/features/presentation/screens/auth/signup_screen.dart';
import 'package:localwise/features/presentation/screens/auth/otp_screen.dart';
import 'package:localwise/features/presentation/screens/auth/verify_screen.dart';
import 'package:localwise/core/widgets/custom_text_field.dart';

class ForgotScreen extends StatelessWidget {
  const ForgotScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
      body: SizedBox.expand(
        child: Stack(
          children: [
            /// 🔹 Background Image (FIXED)
            Positioned.fill(
              child: Image.asset(Images.ForgotBg, fit: BoxFit.fitHeight),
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

            /// 🔹 Back Button (Better Style)
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child:  GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },

                  child:CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.white.withOpacity(0.25),
                    child: const Icon(
                      Icons.arrow_back_ios_new,
                      color: Colors.white,
                      size: 18,
                    ),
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
                  /// Title
                  Text(
                    "Forgot Password?",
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
                    "Don't worry! We'll send you a reset code",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color:MyColors.whiteColor,
                      fontSize: 3.8.sp,
                      fontFamily: 'Urbanist',
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 36),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Email or Mobile Number",
                      style: TextStyle(
                        color:MyColors.whiteColor,
                        fontSize: 3.8.sp,
                        fontFamily: 'Urbanist',
                        height: 1.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  CustomTextField(
                    hint: "Email or Mobile Number",
                    keyboardType: TextInputType.emailAddress,
                  ),

                  const SizedBox(height: 18),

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
                          MaterialPageRoute(builder: (context) => const VerifyOtpScreen()),
                        );
                      },
                      child: Text(
                        "Send Reset Code",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 3.8.sp,
                          fontFamily: 'Urbanist',
                        ),
                      ),
                    ),


                  ),

                  const SizedBox(height: 25),

                  /// Bottom Text
                  Text.rich(
                    TextSpan(
                      text: "Remember your password? ",
                      style: TextStyle(color: Colors.white70, fontSize: 3.5.sp,
                        fontFamily: 'Urbanist',),
                      children: [
                        TextSpan(
                          text: "Sign In",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 3.8.sp,
                            fontFamily: 'Urbanist',
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
