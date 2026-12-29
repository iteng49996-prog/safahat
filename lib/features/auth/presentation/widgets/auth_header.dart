import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';

class AuthHeader extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subtitle;
  final bool showBackButton;

  const AuthHeader({
    super.key,
    required this.imagePath,
    required this.title,
    required this.subtitle,
    this.showBackButton = true,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Column(
      children: [
        if (showBackButton)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: IconButton(
              onPressed: () => Navigator.maybePop(context),
              icon: Icon(
                Icons.chevron_right_rounded,
                size: 32.r,
                color: colors.textPrimary,
              ),
            ),
          )
        else
          SizedBox(height: 48.h),
        Image.asset(imagePath, height: 120.h),
        SizedBox(height: 4.h),
        Text(
          title,
          style: mainTextStyle.copyWith(fontSize: 30.sp, color: colors.textPrimary),
        ),
        SizedBox(height: 3.h),
        Text(
          subtitle,
          style: smallTextStyle.copyWith(
            fontSize: 13.sp,
            color: colors.textGrey,
          ),
        ),
      ],
    );
  }
}