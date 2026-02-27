import 'package:flutter/material.dart';
import 'package:localwise/core/utils/app_images.dart';
import 'package:localwise/core/widgets/custom_text_field.dart';
import 'package:localwise/core/utils/app_colors.dart';
import 'package:localwise/core/constants/size_config.dart';
import 'package:localwise/features/presentation/screens/auth/login_with_otp.dart';
import 'package:localwise/features/presentation/screens/auth/forgot_screen.dart';
import 'package:localwise/features/presentation/screens/auth/signup_screen.dart';
import 'package:flutter/gestures.dart';

import '../home/home_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Stack(
          children: [
            /// 🔹 Background Image
            Positioned.fill(
              child: Image.asset(
                Images.loginbg,
                fit: BoxFit.cover,
              ),
            ),

            /// 🔹 Gradient Overlay
            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: MyGradients.splashGradient,
                ),
              ),
            ),

            /// 🔹 Content
            SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 30),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: CircleAvatar(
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
                     SizedBox(height: 12.sp),
                    Container(
                      height: 90,
                      width: 90,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: Image.asset(Images.logo),
                    ),
                    const SizedBox(height: 25),

                    /// Title
                    Text(
                      "Welcome back!",
                      style: TextStyle(
                        fontSize: 6.sp,
                        fontFamily: 'Urbanist',
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Sign in to continue discovering",
                      style: TextStyle(
                        fontSize: 3.8.sp,
                        fontFamily: 'Urbanist',
                        color: Colors.white70,
                      ),
                    ),

                    const SizedBox(height: 35),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Email or Mobile Number",
                        style: TextStyle(
                          color: MyColors.whiteColor,
                          fontSize: 3.8.sp,
                          fontFamily: 'Urbanist',
                          height: 1.5,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),

                    /// Email Field
                    CustomTextField(
                      hint: "your@email.com or mobile",
                      keyboardType: TextInputType.emailAddress,
                    ),

                    SizedBox(height: 18),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Password",
                        style: TextStyle(
                          color: MyColors.whiteColor,
                          fontSize: 3.8.sp,
                          fontFamily: 'Urbanist',
                          height: 1.5,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    CustomTextField(
                      hint: "Enter your password",
                      isPassword: true,
                    ),

                    const SizedBox(height: 14),

                    /// Row (OTP + Forgot)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (context) => const LoginWithOtpScreen(),
                              ),
                            );
                          },
                          child: Text(
                            "Login with OTP",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 3.2.sp,
                              fontFamily: 'Urbanist',
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const ForgotScreen(),
                              ),
                            );
                          },
                          child: Text(
                            "Forgot password?",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 3.2.sp,
                              fontFamily: 'Urbanist',
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),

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

                          Navigator.push(context, MaterialPageRoute(builder: (context){
                            return HomeScreen();
                          }));
                        },
                        child: Text(
                          "Sign In",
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
                        text: "Don't have an account? ",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 3.5.sp,
                          fontFamily: 'Urbanist',
                        ),
                        children: [
                          TextSpan(
                            text: "Create Account",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 3.8.sp,
                              fontFamily: 'Urbanist',
                            ),
                            recognizer:
                                TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => const SignUpScreen(),
                                      ),
                                    );
                                  },
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
