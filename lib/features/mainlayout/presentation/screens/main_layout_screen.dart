import 'package:flutter/material.dart';
import 'package:safahat/core/navigation/main_tab.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/features/favorites/presentation/screens/favorites_screen.dart';
import 'package:safahat/features/orders/presentation/screens/orders_screen.dart';
import 'package:safahat/features/profile/presentation/screens/profile_screen.dart';

import '../../../home/presentation/screens/home_screen.dart';
import '../widgets/app_bottom_nav_bar.dart';

class MainLayoutScreen extends StatefulWidget {
  const MainLayoutScreen({super.key});

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  int _currentIndex = mainTabIndex.value;

  @override
  void initState() {
    super.initState();
    mainTabIndex.addListener(_syncTab);
  }

  @override
  void dispose() {
    mainTabIndex.removeListener(_syncTab);
    super.dispose();
  }

  void _syncTab() => setState(() => _currentIndex = mainTabIndex.value);

  late final List<Widget> _pages = [
    const HomeScreen(),
    // "تصفح الكتب" بالمفضلة الفاضية بيرجّع للرئيسية.
    FavoritesScreen(onBrowseTap: () => mainTabIndex.value = 0),
    const OrdersScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.of(context).background,
        body: IndexedStack(index: _currentIndex, children: _pages),
        bottomNavigationBar: AppBottomNavBar(
          currentIndex: _currentIndex,
          onTap: (index) => mainTabIndex.value = index,
        ),
      ),
    );
  }
}
