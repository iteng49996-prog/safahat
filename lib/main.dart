import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safahat/core/prefs/splash_prefs.dart';
import 'core/di/injection.dart';
import 'core/widget/app_frame.dart';
import 'core/prefs/locale_prefs.dart';
import 'core/theme/locale_cubit.dart';
import 'l10n/app_localizations.dart';
import 'core/prefs/theme_prefs.dart';
import 'core/resources/colors_and_styles.dart';
import 'core/routing/routing.dart';
import 'core/secure_storage/token_storage_provider.dart';
import 'core/theme/theme_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ScreenUtil.ensureScreenSize();

  final seen = await SplashPrefs.hasSeenOnboarding();
  final loggedIn = await tokenStorage.hasAccessToken();
  final themeMode = await ThemePrefs.getMode();
  final localeCode = await LocalePrefs.getCode();
  setAppLanguage(localeCode);

  final String initialRoute = !seen
      ? Routes.splashScreen
      : (loggedIn ? Routes.mainLayout : Routes.login);
  setupDI();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ThemeCubit(themeMode)),
        BlocProvider(create: (_) => LocaleCubit(Locale(localeCode))),
      ],
      child: AppFrame(child: MyApp(initialRoute: initialRoute)),
    ),
  );
}

ThemeData _buildTheme(Brightness brightness) {
  final isDark = brightness == Brightness.dark;
  final colors = isDark ? AppColors.dark : AppColors.light;

  final scheme = ColorScheme.fromSeed(
    seedColor: appPrimaryColor600,
    brightness: brightness,
  ).copyWith(
    primary: colors.primary,
    onPrimary: isDark ? appNavyColor : appWhiteColor,
    surface: colors.card,
    onSurface: colors.textPrimary,
    onSurfaceVariant: colors.textGrey,
    surfaceContainerLow: colors.card,
    surfaceContainer: colors.card,
    surfaceContainerHigh: colors.card,
    outline: colors.outline,
    outlineVariant: colors.border,
    error: colors.error,
    inverseSurface: isDark ? colors.iconBackground : appNavyColor,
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
    return Builder(
      builder: (_) => BlocListener<LocaleCubit, Locale>(
        // منعيد رسم كل الشاشات لما تتغيّر اللغة
        listener: (context, _) {
          void rebuild(Element element) {
            element.markNeedsBuild();
            element.visitChildren(rebuild);
          }

          (context as Element).visitChildren(rebuild);
        },
        child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp(
            locale: context.watch<LocaleCubit>().state,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            title: tr.appName,
            debugShowCheckedModeBanner: false,
            theme: _buildTheme(Brightness.light),
            darkTheme: _buildTheme(Brightness.dark),
            themeMode: themeMode,
            initialRoute: initialRoute,

            onGenerateInitialRoutes: (name) =>
                [onGenerateRoute(RouteSettings(name: name))!],
            onGenerateRoute: onGenerateRoute,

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
        ),
      ),
    );
  }
}