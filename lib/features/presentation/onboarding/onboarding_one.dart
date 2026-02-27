import 'package:flutter/material.dart';
import 'package:localwise/core/constants/size_config.dart';
import 'package:localwise/core/utils/app_colors.dart';
import 'package:localwise/core/utils/app_images.dart';
import 'package:localwise/features/presentation/screens/auth/started_screen.dart';
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  final List<Map<String, String>> onboardingData = [
    {
      "image": Images.onboarding,
      "title": "Discover the\nBest Local Deals",
      "subtitle":
      "Restaurants, salons, shops, and\nservices all in one place.",
    },
    {
      "image": Images.onboarding2,
      "title": "Find Real\nLocal Offers",
      "subtitle":
      "Businesses promote exclusive\ndeals you can use instantly.",
    },
    {
      "image": Images.onboarding3,
      "title": "Contact, Visit,\nand Review",
      "subtitle":
      "Call businesses directly, redeem offers,\nand share your experience.",
    },
  ];


  void _goToStartedScreen() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const StartedScreen(),
      ),
    );
  }
  void _nextPage() {
    if (_currentIndex == onboardingData.length - 1) {
      _goToStartedScreen();   // 👈 navigate here
    } else {
      _controller.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void _skip() {
    _goToStartedScreen();
  }
  void _back() {
    if (_currentIndex != 0) {
      _controller.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _controller,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            itemCount: onboardingData.length,
            itemBuilder: (context, index) {
              return Stack(
                children: [
                  /// Background Image
                  SizedBox(
                    width: double.infinity,
                    height: double.infinity,
                    child: Image.asset(
                      onboardingData[index]["image"]!,
                      fit: BoxFit.cover,
                    ),
                  ),

                  /// Content
                  SafeArea(
                    child: Padding(
                      padding:
                      EdgeInsets.symmetric(horizontal: 6.w),
                      child: Column(
                        children: [
                          /// Skip Button

                          Align(
                            alignment: Alignment.topLeft,
                            child: GestureDetector(
                              onTap: _back,
                              child: Container(
                                margin:
                                EdgeInsets.only(top: 2.h),
                                height: 5.h,
                                width: 5.h,
                                decoration: BoxDecoration(
                                  color:
                                  Colors.black.withOpacity(0.3),
                                  shape: BoxShape.circle,
                                ),
                                child: Image.asset(
                                  Images.arrowBack,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),

                          const Spacer(),

                          /// Title

                          Text(
                            onboardingData[index]["title"]!,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 6.sp,
                              fontFamily: 'Urbanist',
                              fontWeight: FontWeight.bold,
                              color: MyColors.blackColor,
                            ),
                          ),

                          SizedBox(height: 2.h),

                          /// Subtitle
                          Text(
                            onboardingData[index]["subtitle"]!,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 3.8.sp,
                              fontFamily: 'Urbanist',
                              color: Colors.black54,
                            ),
                          ),

                          SizedBox(height: 4.h),

                          /// Indicator
                          Row(
                            mainAxisAlignment:
                            MainAxisAlignment.center,
                            children: List.generate(
                              onboardingData.length,
                                  (i) => _dot(i == _currentIndex),
                            ),
                          ),

                          SizedBox(height: 4.h),

                          /// Continue Button
                          GestureDetector(
                            onTap: _nextPage,
                            child: Container(
                              width: double.infinity,
                              height: 6.h,
                              decoration: BoxDecoration(
                                borderRadius:
                                BorderRadius.circular(30),
                                gradient: const LinearGradient(
                                  colors: [
                                    MyColors.splashOrange,
                                    MyColors.splashPink,
                                  ],
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  _currentIndex ==
                                      onboardingData.length - 1
                                      ? "Get Started"
                                      : "Continue",
                                  style: TextStyle(
                                    fontSize: 4.sp,
                                    color: MyColors.whiteColor,
                                    fontFamily: 'Urbanist',
                                    fontWeight:
                                    FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: 2.h),
                          Align(
                            alignment: Alignment.center,
                            child: TextButton(
                              onPressed: _skip,
                              child: Text(
                                "Skip",
                                style: TextStyle(
                                  fontSize: 3.5.sp,
                                  fontFamily: 'Urbanist',
                                  color: MyColors.blackColor,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _dot(bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: EdgeInsets.symmetric(horizontal: 1.w),
      width: isActive ? 5.w : 2.w,
      height: 1.h,
      decoration: BoxDecoration(
        color: isActive
            ? const Color(0xFFFF6A5C)
            : Colors.grey.shade400,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}