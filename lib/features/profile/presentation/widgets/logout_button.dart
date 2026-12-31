import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';

class LogoutButton extends StatelessWidget {
  const LogoutButton({super.key, required this.onTap,  this.isLoading = false});

  final VoidCallback onTap;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Material(
      color: colors.card,
      borderRadius: BorderRadius.circular(20.r),
      child: InkWell(
        borderRadius: BorderRadius.circular(20.r),
        onTap: isLoading ? null : onTap,
        child: Container(
          height: 56.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(color: colors.error, width: 1.5),
          ),
          child:isLoading
              ? Center(
            child: SizedBox(
              width: 22.r,
              height: 22.r,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: colors.error,
              ),
            ),
          )
              : Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                tr.logout,
                style: smallTextStyle.copyWith(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w800,
                  color: colors.error,
                ),
              ),
              SizedBox(width: 8.w),
              Icon(Icons.logout_rounded, color: colors.error, size: 22.r),
            ],
          ),
        ),
      ),
    );
  }
}