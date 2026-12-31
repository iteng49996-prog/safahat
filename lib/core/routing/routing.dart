import 'package:safahat/features/auth/presentation/otp/screens/otp_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safahat/features/cart/presentation/screens/cart_screen.dart';
import '../../features/auth/presentation/bloc/auth_cubit.dart';
import '../../features/auth/presentation/login/screens/login_screen.dart';
import '../../features/auth/presentation/register/screens/register_screen.dart';
import '../../features/cart/presentation/screens/order_success_screen.dart';
import '../../features/home/domain/entities/book.dart';
import '../../features/home/presentation/bloc/home_cubit.dart';
import '../../features/home/presentation/screens/book_details_screen.dart';
import '../../features/mainlayout/presentation/screens/main_layout_screen.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';
import '../di/injection.dart';
import '../../features/profile/presentation/bloc/profile_cubit.dart';


abstract class Routes
{
  static const String mainLayout = "/mainLayout";

  static const String splashScreen = "/splash_screen";

  static const String homepage = "/home_page";

  static const String bookDetails = "/book_details";

  static const String cart = "/cart";

  static const orderSuccess = '/order-success';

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

    case Routes.mainLayout:
      return MaterialPageRoute(
        builder: (_) => MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => sl<HomeCubit>()..load(),),
            BlocProvider(create: (_) => sl<AuthCubit>()),
            BlocProvider(create: (_) => sl<ProfileCubit>()),
          ],
          child: const MainLayoutScreen(),
        ),
        settings: settings,
      );

    case Routes.orderSuccess:
      final orderId = settings.arguments as int;
      return MaterialPageRoute(
        builder: (_) => OrderSuccessScreen(orderId: orderId),
      );

    case Routes.bookDetails:
      return MaterialPageRoute(
        builder: (_) => BookDetailsScreen(book: settings.arguments as Book),
        settings: settings,
      );

    case Routes.register:
      return MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) => sl<AuthCubit>(),
          child: const RegisterScreen(),
        ),
        settings: settings,
      );

    case Routes.login:
      return MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) => sl<AuthCubit>(),
          child: const LoginScreen(),
        ),
        settings: settings,
      );
      case Routes.verifyOtpScreen:
      return MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) => sl<AuthCubit>(),
          child: OtpScreen(phone: settings.arguments as String),
        ),
        settings: settings,
      );

    case Routes.cart:
  return MaterialPageRoute(
    builder: (_) => const CartScreen(),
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