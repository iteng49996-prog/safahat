import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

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
            width: 170,
            height: 170,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colors.softTop,
            ),
            child: Icon(Icons.menu_book_rounded,
                size: 72, color: colors.primary),
          ),
          const SizedBox(height: 28),
          Text(
            'طلبيتك فارغة',
            style: mainTextStyle.copyWith(
              fontSize: 20,
              color: colors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'أضف كتباً إلى طلبيتك لتبدأ رحلة قراءة جديدة',
            textAlign: TextAlign.center,
            style: smallTextStyle.copyWith(
              fontSize: 13,
              color: colors.textGrey,
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: 200,
            child: GradientButton(
              text: 'تصفح الكتب',
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    );
  }
}
