import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';

class PhoneCodeSuffix extends StatelessWidget {
  const PhoneCodeSuffix({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Center(
          widthFactor: 1,
          child: Text(
            '+963',
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.of(context).textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}