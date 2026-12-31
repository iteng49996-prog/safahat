import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';

class FavoritesEmptyState extends StatelessWidget {
  const FavoritesEmptyState({super.key, this.onBrowseTap});

  final VoidCallback? onBrowseTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 180.w,
            height: 150.r,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 150.r,
                  height: 150.r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: colors.softTop,
                  ),
                ),
                Icon(Icons.favorite_rounded,
                    size: 64.r, color: colors.error.withAlpha(200)),
                Positioned(
                  bottom: 6.h,
                  left: 14.w,
                  child: Container(
                    width: 52.w,
                    height: 8.h,
                    decoration: BoxDecoration(
                      color: colors.primary,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 24.h),
          Text(
            tr.noFavorites,
            textAlign: TextAlign.center,
            style: mainTextStyle.copyWith(
              fontSize: 18.sp,
              color: colors.textPrimary,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            tr.favoritesHint,
            textAlign: TextAlign.center,
            style: smallTextStyle.copyWith(
              fontSize: 13.sp,
              color: colors.textGrey,
            ),
          ),
          SizedBox(height: 22.h),
          SizedBox(
            width: 190.w,
            height: 50.h,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: buildGradient([colors.buttonStart, colors.buttonEnd]),
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(16.r),
                  onTap: onBrowseTap,
                  child: Center(
                    child: Text(
                      tr.browseBooks,
                      style: smallTextStyle.copyWith(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}