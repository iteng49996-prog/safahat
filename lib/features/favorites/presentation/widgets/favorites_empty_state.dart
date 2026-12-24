import 'package:flutter/material.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';

/// حالة المفضلة الفاضية (مطابقة للتصميم)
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
          // رسمة مبسطة بالأيقونات (الرسمة الأصلية صورة)
          SizedBox(
            width: 180,
            height: 150,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: colors.softTop,
                  ),
                ),
                Icon(Icons.favorite_rounded,
                    size: 64, color: colors.error.withAlpha(200)),
                Positioned(
                  bottom: 6,
                  left: 14,
                  child: Container(
                    width: 52,
                    height: 8,
                    decoration: BoxDecoration(
                      color: colors.primary,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'لم تضف أي كتاب للمفضلة بعد',
            textAlign: TextAlign.center,
            style: mainTextStyle.copyWith(
              fontSize: 18,
              color: colors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'اضغط على رمز القلب لحفظ الكتب التي تحبها',
            textAlign: TextAlign.center,
            style: smallTextStyle.copyWith(
              fontSize: 13,
              color: colors.textGrey,
            ),
          ),
          const SizedBox(height: 22),
          SizedBox(
            width: 190,
            height: 50,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: buildGradient([colors.buttonStart, colors.buttonEnd]),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: onBrowseTap,
                  child: Center(
                    child: Text(
                      'تصفح الكتب',
                      style: smallTextStyle.copyWith(
                        fontSize: 15,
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
