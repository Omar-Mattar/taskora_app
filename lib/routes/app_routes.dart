import 'package:flutter/material.dart';
import 'package:taskora_app/features/splash/screens/home_screen.dart';
import 'package:taskora_app/features/onboarding/screens/onboarding_screen.dart';
import 'package:taskora_app/features/splash/screens/splash_screen.dart';

class AppRoutes {

  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String home = '/home';


  static Map<String, WidgetBuilder> routes = {
    splash: (context) => const SplashScreen(),
    onboarding: (context) => const OnboardingScreen(),
    home: (context) => const HomeScreen(),
  };
}