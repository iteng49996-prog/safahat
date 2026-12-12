import 'package:flutter/material.dart';
import 'package:safahat/core/prefs/splash_prefs.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/core/routing/routing.dart';
import 'package:safahat/core/secure_storage/token_storage_provider.dart';
import '../widgets/splash_slide.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;
  static const int _pageCount = 2;
  bool _finishing = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _onDone() async {
    if (_finishing) return;
    _finishing = true;

    await SplashPrefs.setSeenOnboarding();
    if (!mounted) return;

    final isLoggedIn = await tokenStorage.hasAccessToken();
    if (!mounted) return;

    Navigator.pushReplacementNamed(
      context,
      isLoggedIn ? Routes.mainLayout : Routes.register,
    );
  }

  void _goToPage(int index) {
    _controller.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: _controller,
            physics: const ClampingScrollPhysics(),
            onPageChanged: (index) {
              setState(() => _currentPage = index);
              if (index == _pageCount - 1) {
                Future.delayed(const Duration(milliseconds: 400), () {
                  if (mounted && _currentPage == _pageCount - 1) _onDone();
                });
              }
            },
            children: [
              SplashSlide(
                imagePath: 'assets/images/logo.gif',
                textColor: Colors.white,
                decorated: true,
                gradient: buildGradient(
                  const [appNavyColor, appPrimaryColor600],
                ),
              ),
              SplashSlide(
                imagePath: 'assets/images/logo.gif',
                textColor: appNavyColor,
                gradient: buildGradient(
                  const [Color(0xFFFFE08A), appAccentColor],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ],
          ),
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_pageCount, (index) {
                final isActive = index == _currentPage;
                return GestureDetector(
                  onTap: () => _goToPage(index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: isActive ? 22 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: isActive
                          ? (_currentPage == 0 ? appAccentColor : appNavyColor)
                          : (_currentPage == 0
                          ? appWhiteColor.withAlpha(120)
                          : appNavyColor.withAlpha(80)),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}