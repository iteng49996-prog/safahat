import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safahat/core/prefs/splash_prefs.dart';


import 'core/di/injection.dart';
import 'core/prefs/theme_prefs.dart';
import 'core/resources/colors_and_styles.dart';
import 'core/routing/routing.dart';
import 'core/secure_storage/token_storage_provider.dart';
import 'core/theme/theme_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final seen = await SplashPrefs.hasSeenOnboarding();
  final loggedIn = await tokenStorage.hasAccessToken();
  final themeMode = await ThemePrefs.getMode();

  final String initialRoute = !seen
      ? Routes.splashScreen
      : (loggedIn ? Routes.mainLayout : Routes.login);
  setupDI();

  runApp(
    BlocProvider(
      create: (_) => ThemeCubit(themeMode),
      child: MyApp(initialRoute: initialRoute),
    ),
  );
}

ThemeData _buildTheme(Brightness brightness) {
  final isDark = brightness == Brightness.dark;
  final colors = isDark ? AppColors.dark : AppColors.light;

  // هي الألوان بتاخدها تلقائياً النوافذ والـ sheets والـ SnackBar وغيرها.
  final scheme = ColorScheme.fromSeed(
    seedColor: appPrimaryColor600,
    brightness: brightness,
  ).copyWith(
    primary: colors.primary,
    onPrimary: isDark ? appNavyColor : appWhiteColor,
    surface: colors.card,
    onSurface: colors.textPrimary,
    onSurfaceVariant: colors.textGrey,
    surfaceContainerLow: colors.card, // BottomSheet
    surfaceContainer: colors.card,
    surfaceContainerHigh: colors.card, // Dialog
    outline: colors.outline,
    outlineVariant: colors.border,
    error: colors.error,
    inverseSurface: isDark ? colors.iconBackground : appNavyColor, // SnackBar
    onInverseSurface: isDark ? colors.textPrimary : appWhiteColor,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: scheme,
    scaffoldBackgroundColor: colors.background,
    canvasColor: colors.card,
  );
}

class MyApp extends StatelessWidget {
  final String initialRoute;
  const MyApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, themeMode) {
        return MaterialApp(
          title: 'صفحات',
          debugShowCheckedModeBanner: false,
          theme: _buildTheme(Brightness.light),
          darkTheme: _buildTheme(Brightness.dark),
          themeMode: themeMode,
          initialRoute: initialRoute,
          // بدونها Flutter بيفتح صفحة "No route defined" تحت الشاشة الأولى.
          onGenerateInitialRoutes: (name) =>
              [onGenerateRoute(RouteSettings(name: name))!],
          onGenerateRoute: onGenerateRoute,
          // أيقونات شريط الحالة: فاتحة بالداكن وغامقة بالفاتح.
          builder: (context, child) {
            final isDark = Theme.of(context).brightness == Brightness.dark;
            return AnnotatedRegion<SystemUiOverlayStyle>(
              value: (isDark
                      ? SystemUiOverlayStyle.light
                      : SystemUiOverlayStyle.dark)
                  .copyWith(statusBarColor: Colors.transparent),
              child: child!,
            );
          },
        );
      },
    );
  }
}