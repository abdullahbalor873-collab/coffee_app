import 'package:flutter/material.dart';
import 'package:exercise_projects/features/auth/favorites/screens/cart_screen.dart';

import 'package:exercise_projects/features/onboariding/presentation/screens/landing_screen.dart';
import 'package:exercise_projects/features/auth/favorites/screens/login_screen.dart';
import 'package:exercise_projects/features/auth/favorites/screens/register_screen.dart';
import 'package:exercise_projects/features/main_layout/main_layout.dart';

abstract class Routes {
  static const String mainLayout = "/mainLayout";
  static const String landingPages = "/"; // جعلناها سلاش مباشرة لتطابق الـ initialRoute
  static const String homepage = "home_page";

  /// auth related
  static const String register = "/auth/register";
  static const String login = "/auth/login";
  static const String confirmAccount = "/auth/confirm_account";
  static const String forgetPassword = "/auth/forget_password";
  static const String resetPassword = "/auth/reset_password";
  static const String cartScreen = "/cart/cart_screen";

  /// drawer items
  static const String aboutUs = "/aboutUs";
  static const String searchScreen = "/searchScreen";
  static const String privacyPolicy = "/privacyPolicy";
  static const String socialMedia = "/socialMedia";

  static const String profile = "/user_profile";
  static const String notifications = "/notifications";
  static const String moreScreen = "/moreScreen";
  static const String favorites = "/favorites";
  static const String appUpdates = "/appUpdates";

  // تم إدخال المتغير والدالة داخل الكلاس لتعمل بشكل صحيح عند الاستدعاء
  static bool isLoggedIn = false;

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case landingPages: // فحص السلاش الرئيسي لفتح الشاشات الثلاثة
        return MaterialPageRoute(
          builder: (_) => const LandingScreen(),
          settings: const RouteSettings(name: landingPages),
        );
      case cartScreen:
      return MaterialPageRoute(builder: (_)=>const CartScreen(),
      settings: const RouteSettings(name:cartScreen), 
      );
      case mainLayout:
        return MaterialPageRoute(
          builder: (_) => const MainLayout(),
          settings: const RouteSettings(name: mainLayout),
        );

      case login:
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
          settings: const RouteSettings(name: login),
        );

      case register:
        return MaterialPageRoute(
          builder: (_) => const RegisterScreen(),
          settings: const RouteSettings(name: register),
        );

      default:
        // إذا ضاع فلاتر يرجع لشاشة الـ Landing لمنع الشاشة الحمراء تماماً
        return MaterialPageRoute(
          builder: (_) => const LandingScreen(),
          settings: const RouteSettings(name: landingPages),
        );
    }
  }
}