import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safahat/core/widget/user_header.dart';
import 'package:safahat/features/profile/presentation/widgets/logout_button.dart';
import 'package:safahat/features/profile/presentation/widgets/profile_header_section.dart';
import 'package:safahat/features/profile/presentation/widgets/profile_menu_card.dart';
import 'package:safahat/features/profile/presentation/widgets/profile_menu_item.dart';
import '../../../../core/routing/routing.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../auth/presentation/bloc/auth_cubit.dart';
import '../../../auth/presentation/bloc/auth_states.dart';
import '../../../favorites/presentation/bloc/favorites_store.dart';
import '../../../home/presentation/bloc/home_cubit.dart';
import '../../../home/presentation/bloc/home_states.dart';
import '../utils/phone_display.dart';
import '../widgets/theme_mode_sheet.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _confirmLogout(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('تسجيل الخروج'),
        content: const Text('هل تريد تسجيل الخروج؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('خروج'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      context.read<AuthCubit>().logout();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (p, c) => p.user != c.user,
      builder: (context, state) {
        final name = state.user?.name ?? '';
        final phone = formatPhoneForDisplay(state.user?.phone ?? '');

        return Column(
          children: [
            UserHeader(userName: name),
            Expanded(
              child: ListView(
                padding: EdgeInsets.all(20.r),
                children: [
                  SizedBox(height: 8.h),
                  ProfileHeaderSection(
                    name: name,
                    phone: phone,
                    onEditTap: () {},
                    onCameraTap: () {},
                  ),
                  SizedBox(height: 24.h),
                  ProfileMenuCard(
                    children: [
                      ProfileMenuItem(
                        icon: Icons.bar_chart_rounded,
                        title: 'التقارير',
                        onTap: () {},
                      ),
                      BlocBuilder<ThemeCubit, ThemeMode>(
                        builder: (context, mode) => ProfileMenuItem(
                          icon: Icons.palette_outlined,
                          title: 'المظهر',
                          trailingText: themeModeLabel(mode),
                          onTap: () => showThemeModeSheet(context),
                        ),
                      ),
                      ProfileMenuItem(
                        icon: Icons.language_rounded,
                        title: 'اللغة',
                        trailingText: 'العربية',
                        onTap: () {},
                      ),
                      ProfileMenuItem(
                        icon: Icons.help_outline_rounded,
                        title: 'الأسئلة الشائعة',
                        onTap: () {},
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  BlocConsumer<AuthCubit, AuthState>(
                    listenWhen: (p, c) => p.logoutState != c.logoutState,
                    listener: (context, state) {
                      if (state.logoutState == StateValue.loaded) {
                        favoritesCubit.clear();
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          Routes.login,
                          (_) => false,
                        );
                      } else if (state.logoutState == StateValue.error) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(state.logoutMessage)),
                        );
                      }
                    },
                    buildWhen: (p, c) => p.logoutState != c.logoutState,
                    builder: (context, state) => LogoutButton(
                      isLoading: state.logoutState == StateValue.loading,
                      onTap: () => _confirmLogout(context),
                    ),
                  ),
                  SizedBox(height: 24.h),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
