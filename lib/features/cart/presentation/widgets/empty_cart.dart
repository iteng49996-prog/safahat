import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/resources/colors_and_styles.dart';
import '../../../../core/widget/gradient_button.dart';

class EmptyCart extends StatelessWidget {
  const EmptyCart();

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 170.r,
            height: 170.r,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colors.softTop,
            ),
            child: Icon(Icons.menu_book_rounded,
                size: 72.r, color: colors.primary),
          ),
          SizedBox(height: 28.h),
          Text(
            tr.emptyCart,
            style: mainTextStyle.copyWith(
              fontSize: 20.sp,
              color: colors.textPrimary,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            tr.emptyCartHint,
            textAlign: TextAlign.center,
            style: smallTextStyle.copyWith(
              fontSize: 13.sp,
              color: colors.textGrey,
            ),
          ),
          SizedBox(height: 24.h),
          SizedBox(
            width: 200.w,
            child: GradientButton(
              text: tr.browseBooks,
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    );
  }
}
