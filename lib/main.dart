import 'package:flutter/material.dart';
import 'package:safahat/core/prefs/splash_prefs.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/core/routing/routing.dart';
import 'package:safahat/core/secure_storage/token_storage_provider.dart';

import 'core/di/injection.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final seen = await SplashPrefs.hasSeenOnboarding();
  final loggedIn = await tokenStorage.hasAccessToken();

  final String initialRoute = !seen
      ? Routes.splashScreen
      : (loggedIn ? Routes.mainLayout : Routes.login);
  setupDI();
  runApp(MyApp(initialRoute: initialRoute));
}

class MyApp extends StatelessWidget {
  final String initialRoute;
  const MyApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'صفحات',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: appPrimaryColor600),
      ),
      initialRoute: initialRoute,
      onGenerateRoute: onGenerateRoute,
    );
  }
}