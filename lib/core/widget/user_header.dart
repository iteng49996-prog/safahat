import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/services.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';

class UserHeader extends StatelessWidget {
  const UserHeader({
    super.key,
    required this.userName,
    this.avatarUrl,
    this.cartCount = 0,
    this.hasUnreadNotifications = false,
    this.onCartTap,
    this.onNotificationsTap,
  });

  final String userName;
  final String? avatarUrl;
  final int cartCount;
  final bool hasUnreadNotifications;
  final VoidCallback? onCartTap;
  final VoidCallback? onNotificationsTap;

  @override
  Widget build(BuildContext context) {
    final initial = userName.trim().isEmpty ? '؟' : userName.trim()[0];
    final colors = AppColors.of(context);

    final header = Container(
      decoration: BoxDecoration(
        gradient: buildGradient(
          [colors.headerTop, colors.headerBottom],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 18.h),
          child: Row(
            children: [
              _Avatar(initial: initial, avatarUrl: avatarUrl),
              SizedBox(width: 12.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tr.welcome,
                    style: smallTextStyle.copyWith(
                      fontSize: 13.sp,
                      color: Colors.white70,
                    ),
                  ),
                  Text(
                    userName,
                    style: mainTextStyle.copyWith(
                      fontSize: 19.sp,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              _HeaderIconButton(
                icon: Icons.notifications_none_rounded,
                onTap: onNotificationsTap,
                badge: hasUnreadNotifications
                    ? PositionedDirectional(
                        top: 11.r,
                        start: 12.r,
                        child: Container(
                          width: 9.r,
                          height: 9.r,
                          decoration: const BoxDecoration(
                            color: appErrorColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                      )
                    : null,
              ),
              SizedBox(width: 10.w),
              _HeaderIconButton(
                icon: Icons.shopping_basket_outlined,
                onTap: onCartTap,
                badge: cartCount > 0
                    ? PositionedDirectional(
                        top: -2.r,
                        end: -2.r,
                        child: Container(
                          constraints: BoxConstraints(
                            minWidth: 18.r,
                            minHeight: 18.r,
                          ),
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: appAccentColor,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            cartCount > 9 ? '9+' : '$cartCount',
                            style: smallTextStyle.copyWith(
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w800,
                              color: appNavyColor,
                              height: 1.2,
                            ),
                          ),
                        ),
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );

    // الهيدر غامق بالوضعين، فأيقونات شريط الحالة لازم تكون فاتحة.
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: header,
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.initial, this.avatarUrl});

  final String initial;
  final String? avatarUrl;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50.r,
      height: 50.r,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: buildGradient(const [appAccentColor, Color(0xFFFFE9A8)]),
        boxShadow: const [
          BoxShadow(
            color: Color(0x33000000),
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      foregroundDecoration: avatarUrl == null
          ? null
          : BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                image: NetworkImage(avatarUrl!),
                fit: BoxFit.cover,
              ),
            ),
      child: Text(
        initial,
        style: mainTextStyle.copyWith(fontSize: 22.sp, color: appNavyColor),
      ),
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  const _HeaderIconButton({required this.icon, this.onTap, this.badge});

  final IconData icon;
  final VoidCallback? onTap;

  final Widget? badge;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 48.r,
      height: 48.r,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: Material(
              color: Colors.white12,
              shape: const CircleBorder(
                side: BorderSide(color: Colors.white24),
              ),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: onTap,
                child: Icon(icon, color: Colors.white, size: 24.r),
              ),
            ),
          ),
          if (badge != null) badge!,
        ],
      ),
    );
  }
}
