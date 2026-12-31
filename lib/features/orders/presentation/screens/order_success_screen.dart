import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safahat/core/di/injection.dart';
import 'package:safahat/core/navigation/main_tab.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/core/widget/gradient_button.dart';
import 'package:safahat/features/orders/presentation/bloc/orders_cubit.dart';


class OrderSuccessScreen extends StatelessWidget {
  const OrderSuccessScreen({super.key, required this.orderId});

  final int orderId;


  void _backToRoot(BuildContext context, {int tab = 0}) {
    sl<OrdersCubit>().load();
    mainTabIndex.value = tab;
    Navigator.popUntil(context, (route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Directionality(
      textDirection: Directionality.of(context),
      child: Scaffold(
        backgroundColor: colors.background,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // دائرة الصح الخضراء
                Container(
                  width: 124.r,
                  height: 124.r,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: colors.successFill,
                  ),
                  child: Container(
                    width: 96.r,
                    height: 96.r,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: colors.success,
                    ),
                    child: Icon(
                      Icons.check_rounded,
                      color: Colors.white,
                      size: 52.r,
                    ),
                  ),
                ),
                SizedBox(height: 28.h),
                Text(
                  tr.orderSent,
                  style: mainTextStyle.copyWith(
                    fontSize: 24.sp,
                    color: colors.textPrimary,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  tr.awaitingApproval,
                  style: smallTextStyle.copyWith(
                    fontSize: 14.sp,
                    color: colors.textGrey,
                  ),
                ),
                SizedBox(height: 28.h),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                  decoration: BoxDecoration(
                    color: colors.card,
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Row(
                    children: [
                      Text(
                        tr.orderNumber,
                        style: smallTextStyle.copyWith(
                          fontSize: 14.sp,
                          color: colors.textGrey,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '#$orderId',
                        style: smallTextStyle.copyWith(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w800,
                          color: colors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 28.h),
                GradientButton(
                  text: tr.viewMyOrders,
                  onPressed: () => _backToRoot(context, tab: 2),
                ),
                SizedBox(height: 12.h),
                TextButton(
                  onPressed: () => _backToRoot(context),
                  child: Text(
                    tr.backHome,
                    style: smallTextStyle.copyWith(
                      fontSize: 14.sp,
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