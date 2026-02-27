import 'package:flutter/material.dart';
import 'package:localwise/core/widgets/custom_text_field.dart';
import 'package:localwise/core/utils/app_images.dart';
import 'package:localwise/core/utils/app_colors.dart';
import 'package:localwise/core/constants/size_config.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Stack(
          children: [
            /// 🔹 Background Image
            Positioned.fill(
              child: Image.asset(Images.loginbg, fit: BoxFit.cover),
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

                    /// Back Button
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

                    const SizedBox(height: 30),

                    /// Title
                    Text(
                      "Create Account",
                      style: TextStyle(
                        fontSize: 6.sp,
                        fontFamily: 'Urbanist',
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      "Join LocalWise to discover amazing local businesses",
                      style: TextStyle(
                        fontSize: 3.8.sp,
                        fontFamily: 'Urbanist',
                        color: Colors.white70,
                      ),
                    ),

                    const SizedBox(height: 35),

                    /// 🔹 Full Name
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Full Name",
                        style: TextStyle(
                          color:MyColors.whiteColor,
                          fontSize: 3.8.sp,
                          fontFamily: 'Urbanist',
                          height: 1.5,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    const CustomTextField(hint: "Full Name"),

                    const SizedBox(height: 18),

                    /// 🔹 Email
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Email",
                        style: TextStyle(
                          color:MyColors.whiteColor,
                          fontSize: 3.8.sp,
                          fontFamily: 'Urbanist',
                          height: 1.5,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    const CustomTextField(
                      hint: "Email Address",
                      keyboardType: TextInputType.emailAddress,
                    ),

                    const SizedBox(height: 18),

                    /// 🔹 Mobile
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Mobile Number",
                        style: TextStyle(
                          color:MyColors.whiteColor,
                          fontSize: 3.8.sp,
                          fontFamily: 'Urbanist',
                          height: 1.5,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    const CustomTextField(
                      hint: "Mobile Number",
                      keyboardType: TextInputType.phone,
                    ),

                    const SizedBox(height: 18),

                    /// 🔹 Password
                    ///
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Enter Password",
                        style: TextStyle(
                          color:MyColors.whiteColor,
                          fontSize: 3.8.sp,
                          fontFamily: 'Urbanist',
                          height: 1.5,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    const CustomTextField(
                      hint: "Enter Password",
                      isPassword: true,
                    ),

                    const SizedBox(height: 18),

                    /// 🔹 Checkbox Row
                    Row(
                      children: [
                        Checkbox(
                          value: isChecked,
                          activeColor: Colors.white,
                          checkColor: const Color(0xFFD93A60),
                          side: const BorderSide(color: Colors.white),
                          onChanged: (value) {
                            setState(() {
                              isChecked = value!;
                            });
                          },
                        ),
                        Expanded(
                          child: Text(
                            "I agree to the Terms & Conditions",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 3.2.sp,
                              fontFamily: 'Urbanist',
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    /// 🔹 Sign Up Button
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
                        onPressed: isChecked ? () {} : null,
                        child: Text(
                          "Sign Up",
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
                        text: "Already have an account? ",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 3.4.sp,
                          fontFamily: 'Urbanist',
                        ),
                        children: [
                          TextSpan(
                            text: "Sign In",
                            style: TextStyle(
                              fontSize: 3.8.sp,
                              fontFamily: 'Urbanist',
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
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
