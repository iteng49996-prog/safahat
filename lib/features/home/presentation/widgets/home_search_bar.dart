import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';

class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key, this.onChanged});

  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Container(
        height: 56.h,
        decoration: BoxDecoration(
          color: colors.card,
          borderRadius: BorderRadius.circular(18.r),
          boxShadow: [
            BoxShadow(
              color: Color(0x14242A6B),
              blurRadius: 12.r,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: TextField(
          onChanged: onChanged,
          textInputAction: TextInputAction.search,
          style: smallTextStyle.copyWith(
            fontSize: 14.sp,
            color: colors.textPrimary,
          ),
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: tr.searchBooks,
            hintStyle: hintTextStyle.copyWith(
              fontSize: 14.sp,
              color: colors.textGrey,
            ),
            prefixIcon: Icon(
              Icons.search_rounded,
              color: colors.textGrey,
            ),
            contentPadding: EdgeInsets.symmetric(vertical: 18.h),
          ),
        ),
      ),
    );
  }
}
