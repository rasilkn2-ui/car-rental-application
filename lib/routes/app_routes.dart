import 'package:car_rental_application/view/home/main_screen.dart';
import 'package:flutter/material.dart';

import '../view/auth/login_screen.dart';
import '../view/auth/signup_screen.dart';
import '../view/onboarding/onboarding_screen.dart';
import '../view/profile/settings/settings_screen.dart';
import '../view/splash/splash_screen.dart';

// ✅ Screens

class AppRoutes {
  static const String splash = "/";
  static const String onboarding = "/onboarding";
  static const String login = "/login";
  static const String signup = "/signup";
  static const String home = "/home";
  static const String settings = '/settings';

  static Map<String, WidgetBuilder> routes = {
    splash: (context) => const SplashScreen(),
    onboarding: (context) => const OnboardingScreen(),
    login: (context) => const LoginScreen(),
    signup: (context) => const SignupScreen(),
    home: (context) =>const MainScreen(),
    settings: (context)=>const SettingsScreen(),
  };
}