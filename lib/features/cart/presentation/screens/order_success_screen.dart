import 'package:flutter/material.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/core/widget/gradient_button.dart';

/// شاشة نجاح إرسال الطلب (تصميم: تم إرسال طلبك بنجاح)
class OrderSuccessScreen extends StatelessWidget {
  const OrderSuccessScreen({super.key, required this.orderId});

  final int orderId;

  void _backToHome(BuildContext context) {
    Navigator.popUntil(context, (route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: colors.background,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 124,
                  height: 124,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: colors.successFill,
                  ),
                  child: Container(
                    width: 96,
                    height: 96,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: colors.success,
                    ),
                    child: const Icon(
                      Icons.check_rounded,
                      color: Colors.white,
                      size: 52,
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                Text(
                  'تم إرسال طلبك بنجاح',
                  style: mainTextStyle.copyWith(
                    fontSize: 24,
                    color: colors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'بانتظار موافقة المكتبة',
                  style: smallTextStyle.copyWith(
                    fontSize: 14,
                    color: colors.textGrey,
                  ),
                ),
                const SizedBox(height: 28),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: colors.card,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Text(
                        'رقم الطلب',
                        style: smallTextStyle.copyWith(
                          fontSize: 14,
                          color: colors.textGrey,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '#$orderId',
                        style: smallTextStyle.copyWith(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: colors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                GradientButton(
                  text: 'عرض طلباتي',
                  onPressed: () => _backToHome(context),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => _backToHome(context),
                  child: Text(
                    'العودة إلى الرئيسية',
                    style: smallTextStyle.copyWith(
                      fontSize: 14,
                      color: colors.textGrey,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
