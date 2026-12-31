import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/resources/colors_and_styles.dart';

class CartHeader extends StatelessWidget {
  const CartHeader({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Container(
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
          padding: EdgeInsets.fromLTRB(18.w, 8.h, 20.w, 18.h),
          child: Row(
            children: [
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: Icon(Icons.arrow_forward_ios_rounded,
                    color: Colors.white, size: 20.r),
              ),
              Text(
                tr.myCart,
                style: mainTextStyle.copyWith(
                  fontSize: 20.sp,
                  color: Colors.white,
                ),
              ),
              const Spacer(),
              if (count > 0)
                Text(
                  tr.booksCount(count),
                  style: smallTextStyle.copyWith(color: Colors.white70),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
