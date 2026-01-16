import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class OnboardingContent extends StatelessWidget {
  final String image, title, description;
  final Color textColor;

  const OnboardingContent({
    super.key,
    required this.image,
    required this.title,
    required this.description,
    this.textColor = AppColors.black_2,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 69),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(image, height: 300),
          const SizedBox(height: 40),
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0XFF1E293B),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 1),
            child: Text(
              description,
              style: TextStyle(fontSize: 16, color: textColor),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
