import 'package:flutter/material.dart';

import '../../features/splash/presentation/screens/splash_screen.dart';


abstract class Routes
{
  static const String mainLayout = "/mainLayout";

  static const String splashScreen = "/splash_screen";

  static const String homepage = "/home_page";


  /// auth related
  static const String register = "/auth/register";
  static const String login = "/auth/login";
  static const String confirmAccount = "/auth/confirm_account";
  static const String forgetPassword = "/auth/forget_password";
  static const String resetPassword = "/auth/reset_password";
  static const String verifyOtpScreen = "verify_otp_screen";


  /// drawer items
  static const String aboutUs = "/aboutUs";
  static const String searchScreen = "/searchScreen";
  static const String privacyPolicy = "/privacyPolicy";
  static const String socialMedia = "/socialMedia";


  static const String profile = "/user_profile";



  static const String notifications = "/notifications";
  static const String moreScreen = "/moreScreen";
  static const String appUpdates = "/appUpdates";

}


Route<dynamic>? onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case Routes.splashScreen:
      return MaterialPageRoute(
        builder: (_) => const SplashScreen(),
        settings: settings,
      );


    default:
      return MaterialPageRoute(
        builder: (_) =>
        const Scaffold(body: Center(child: Text("No route defined"))),
        settings: const RouteSettings(name: 'undefined'),
      );
  }

}