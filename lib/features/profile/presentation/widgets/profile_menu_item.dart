import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';

class ProfileMenuItem extends StatelessWidget {
  const ProfileMenuItem({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.trailingText,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final String? trailingText;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
        child: Row(
          children: [
            Container(
              width: 42.r,
              height: 42.r,
              decoration: BoxDecoration(
                color: colors.iconBackground,
                borderRadius: BorderRadius.circular(14.r),
              ),
              child: Icon(icon, color: colors.primary, size: 22.r),
            ),
            SizedBox(width: 14.w),

            Expanded(
              child: Text(
                title,
                style: smallTextStyle.copyWith(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                  color: colors.textPrimary,
                ),
              ),
            ),

            if (trailingText != null) ...[
              Text(
                trailingText!,
                style: smallTextStyle.copyWith(
                  fontSize: 12.sp,
                  color: colors.textGrey,
                ),
              ),
              SizedBox(width: 8.w),
            ],

            Icon(
              Icons.chevron_right_rounded,
              color: colors.textGrey,
              size: 22.r,
            ),
          ],
        ),
      ),
    );
  }
}