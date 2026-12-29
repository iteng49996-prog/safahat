import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/resources/colors_and_styles.dart';

class Field extends StatelessWidget {
  const Field({required this.controller, required this.hint, this.maxLines = 1});

  final TextEditingController controller;
  final String hint;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return TextField(
      controller: controller,
      maxLines: maxLines,
      style: smallTextStyle.copyWith(fontSize: 14.sp, color: colors.textPrimary),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: smallTextStyle.copyWith(fontSize: 13.sp, color: colors.textGrey),
        filled: true,
        fillColor: colors.card,
        contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.r),
          borderSide: BorderSide(color: colors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.r),
          borderSide: BorderSide(color: colors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.r),
          borderSide: BorderSide(color: colors.primary),
        ),
      ),
    );
  }
}
