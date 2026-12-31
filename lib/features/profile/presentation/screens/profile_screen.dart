import 'faq_screen.dart';
import 'package:safahat/core/localization/tr.dart';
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
import '../bloc/profile_cubit.dart';
import '../widgets/profile_dialogs.dart';
import '../widgets/theme_mode_sheet.dart';
import '../widgets/language_sheet.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _confirmLogout(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(tr.logout),
        content: Text(tr.logoutQuestion),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(tr.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(tr.exit),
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

        final avatarUrl = state.user?.avatarUrl;

        return Column(
          children: [
            UserHeader(userName: name, avatarUrl: avatarUrl),
            BlocConsumer<ProfileCubit, ProfileState>(
              listener: (context, profile) {
                if (profile.status == StateValue.loaded) {
                  context.read<HomeCubit>().loadUser();
                } else if (profile.status == StateValue.error) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(profile.message)),
                  );
                }
              },
              builder: (context, profile) =>
                  profile.status == StateValue.loading
                      ? const LinearProgressIndicator()
                      : const SizedBox.shrink(),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.all(20.r),
                children: [
                  SizedBox(height: 8.h),
                  ProfileHeaderSection(
                    name: name,
                    phone: phone,
                    avatarUrl: avatarUrl,
                    onEditTap: () => showEditNameDialog(context, name),
                    onCameraTap: () =>
                        showAvatarSheet(context, hasAvatar: avatarUrl != null),
                  ),
                  SizedBox(height: 24.h),
                  ProfileMenuCard(
                    children: [
                      BlocBuilder<ThemeCubit, ThemeMode>(
                        builder: (context, mode) => ProfileMenuItem(
                          icon: Icons.palette_outlined,
                          title: tr.appearance,
                          trailingText: themeModeLabel(mode),
                          onTap: () => showThemeModeSheet(context),
                        ),
                      ),
                      ProfileMenuItem(
                        icon: Icons.language_rounded,
                        title: tr.language,
                        trailingText: languageNames[
                            Localizations.localeOf(context).languageCode],
                        onTap: () => showLanguageSheet(context),
                      ),
                      ProfileMenuItem(
                        icon: Icons.help_outline_rounded,
                        title: tr.faq,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const FaqScreen()),
                        ),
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
