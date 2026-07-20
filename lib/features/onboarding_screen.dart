import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../assets_helper/app_colors.dart';
import '../assets_helper/app_fonts.dart';
import '../assets_helper/app_image.dart';
import '../helpers/all_routes.dart';
import '../helpers/navigation_service.dart';
import '../helpers/ui_helpers.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final List<String> images = [
    AppImages.onbrd1,
    AppImages.onbrd2,
    AppImages.onbrd3,
  ];

  final PageController _pageController = PageController();
  int _currentIndex = 0;
  int _currentPage = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Image slider
          SizedBox(
            height: 436.h,
            width: double.infinity,
            child: PageView.builder(
              controller: _pageController,
              itemCount: images.length,
              onPageChanged: (index) {
                setState(() {
                  _currentIndex = index;
                  _currentPage = index + 1;
                });
              },
              itemBuilder: (context, index) {
                return Image.asset(
                  images[index],
                  fit: BoxFit.cover,
                );
              },
            ),
          ),

           SizedBox(height: 50.h),

          // Updated Page indicator
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              images.length,
                  (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: _currentIndex == index ? 30 : 10,
                height: 10,
                decoration: BoxDecoration(
                  color: _currentIndex == index ? const Color(0xFF8D13FE) : Colors.grey[300],
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),

           SizedBox(height: 50.h),

          // First text
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              _currentPage == 1 ? "Welcome to DoutorFacil, Your health,\nYour Way" :
              _currentPage == 2 ? "Connect with doctors around the \nclock" :
              "Now, You Tailor Your Health \nExperience",
              maxLines: 2,
              textAlign: TextAlign.center,
              style:  TextFontStyle.urbanist10W600.copyWith(fontSize: 20.sp, color: AppColor.c071431),
            ),
          ),

           SizedBox(height: 20.h),

          // Second text
           Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              _currentPage == 1 ? "Experience seamless access to certified medical professionals anytime, anywhere." :
              _currentPage == 2 ? "Consult with a wide range of healthcare professionals across various fields." :
              "Tell us a but about yourself to receive personalized medical consultations and recommendations",
              textAlign: TextAlign.center,
              maxLines: 3,
              style:  TextFontStyle.urbanist10W400.copyWith(fontSize: 14.sp, color: AppColor.c071431),
            ),
          ),

           Expanded(child: SizedBox()),

          // Button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: ElevatedButton(
                onPressed: () {
                  if (_currentPage < 3) {
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  } else {
                    // Do your final action here, e.g. navigate to profile setup
                    NavigationService.navigateTo(Routes.loginScreen);
                    print("Create Profile tapped");
                  }
                },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffFAFBff),
                elevation: 1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: EdgeInsets.zero, // Important: remove internal padding
              ),
              child: SizedBox(
                width: double.infinity,
                child: Container(
                  width: double.infinity,
                  height: 60.h,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  alignment: Alignment.center,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _currentPage == 1 ? "Get Started" :
                        _currentPage == 2 ? "Next" :
                        "Create Profile",
                        style: TextStyle(
                          fontSize: 16,
                          color: AppColor.c071431,
                          fontWeight: FontWeight.w400
                        ),
                      ),

                      Image.asset(AppImages.arrowBox, height: 41.h, width: 88.w,)
                    ],
                  ),
                ),
              ),
            ),
          ),
          UIHelper.verticalSpace(40.h)
        ],
      ),
    );
  }
}
