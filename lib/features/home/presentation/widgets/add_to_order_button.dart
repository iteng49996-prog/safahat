import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';

class AddToOrderButton extends StatelessWidget {
  const AddToOrderButton({
    super.key,
    required this.isAvailable,
    this.onTap,
  });

  final bool isAvailable;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Container(
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 12.h),
      decoration: BoxDecoration(
        color: colors.card,
        boxShadow: [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 12.r,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: GestureDetector(
          onTap: isAvailable ? onTap : null,
          child: Container(
            height: 56.h,
            decoration: BoxDecoration(
              gradient: isAvailable
                  ? LinearGradient(
                colors: [const Color(0xFFFF9E5C), appSecondaryColor500],
              )
                  : null,
              color: isAvailable ? null : colors.disabled,
              borderRadius: BorderRadius.circular(18.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  isAvailable ? tr.addToOrder : tr.currentlyUnavailable,
                  style: smallTextStyle.copyWith(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w800,
                    color: isAvailable ? Colors.white : colors.onDisabled,
                  ),
                ),
                if (isAvailable) ...[
                  SizedBox(width: 8.w),
                  Icon(Icons.add, color: Colors.white, size: 22.r),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}