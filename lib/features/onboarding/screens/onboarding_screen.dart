import 'package:flutter/material.dart';
import '../widgets/onboarding_content.dart';
import '../../../core/theme/app_colors.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<Map<String, dynamic>> onboardingData = [
    {
      "title": "Follow your projects with ease",
      "description": "\"Manage all your projects and tasks from one place.\"",
      "image": "assets/images/on_boarding1.png",
      "bgColor": Colors.white, // background one 1
      "textColor": AppColors.black_2,
      "btnColor": AppColors.primary,
      "btnTextColor": Colors.white,
    },
    {
      "title": "Calculate your profits easily",
      "description":
          "\"Record the hours worked for each task and let the app calculate...\"",
      "image": "assets/images/on_boarding2.png",
      "bgColor": const Color(0xFFEFE8F8), // background 2
      "textColor": AppColors.black_2,
      "btnColor": AppColors.primary,
      "btnTextColor": Colors.white,
    },
    {
      "title": "Follow your projects with ease",
      "description": "\"Manage all your projects and tasks from one place.\"",
      "image": "assets/images/on_boarding3.png",
      "bgColor": AppColors.primary, // background 3
      "textColor": Colors.white,
      "btnColor": Colors.white,
      "btnTextColor": AppColors.primary,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: onboardingData[_currentIndex]["bgColor"],
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, 'login_screen');
                },
                child: const Text(
                  "Skip",
                  style: TextStyle(color: AppColors.primary),
                ),
              ),
            ),

            //
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: onboardingData.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  return OnboardingContent(
                    title: onboardingData[index]["title"]!,
                    description: onboardingData[index]["description"]!,
                    image: onboardingData[index]["image"]!,
                    textColor: onboardingData[index]["textColor"]!,
                  );
                },
              ),
            ),

            // ...
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                onboardingData.length,
                (index) => buildDot(index),
              ),
            ),

            const SizedBox(height: 10),

            // AppElevatedButton
            Padding(
              padding: const EdgeInsetsGeometry.directional(
                start: 20,
                end: 20,
                bottom: 120,
                top: 0,
              ),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: onboardingData[_currentIndex]["btnColor"],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  onPressed: () {
                    if (_currentIndex == onboardingData.length - 1) {
                      //  الصفحة الأخيرة
                    } else {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.ease,
                      );
                    }
                  },
                  child: Text(
                    _currentIndex == onboardingData.length - 1
                        ? "Get Started"
                        : "Next",
                    style: TextStyle(
                      color: onboardingData[_currentIndex]["btnTextColor"],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ودجيت النقاط
  Widget buildDot(int index) {
    return Container(
      height: 8,
      width: _currentIndex == index ? 35 : 8,
      margin: const EdgeInsets.only(right: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: _currentIndex == index
            ? (_currentIndex != onboardingData.length - 1
                  ? AppColors.primary
                  : AppColors.white)
            : Colors.grey[300],
      ),
    );
  }
}
