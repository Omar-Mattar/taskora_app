import 'package:flutter/material.dart';
// import 'package:taskora_app/features/splash/screens/home_screen.dart';
// import 'package:taskora_app/features/onboarding/screens/onboarding_screen.dart';
// import 'features/splash/screens/splash_screen.dart';
import 'package:taskora_app/routes/app_routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.splash,
      routes: AppRoutes.routes
    );
  }
}
