import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';

class BookQuantityBox extends StatelessWidget {
  const BookQuantityBox({super.key, required this.quantity});

  final int quantity;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [colors.softTop, colors.softBottom],
        ),
        borderRadius: BorderRadius.circular(18.r),
      ),
      child: Row(
        children: [
          Text(
            tr.availableQuantity(quantity),
            style: smallTextStyle.copyWith(
              fontSize: 13.sp,
              fontWeight: FontWeight.w700,
              color: colors.textPrimary,
            ),
          ),
          const Spacer(),
          Icon(
            Icons.menu_book_outlined,
            color: colors.primary,
            size: 24.r,
          ),
        ],
      ),
    );
  }
}