import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/features/home/presentation/widgets/book_cover.dart';
import 'package:safahat/features/orders/domain/entities/order.dart';
import 'package:safahat/features/orders/domain/entities/order_status.dart';
import 'package:safahat/features/orders/presentation/utils/order_date_formatter.dart';
import 'order_chips.dart';


class OrderCard extends StatelessWidget {
  const OrderCard({super.key, required this.order, required this.onTap});

  final Order order;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    final covers = order.items.take(3).toList();
    final extra = order.items.length - covers.length;


    int? nearestDays;
    for (final item in order.items) {
      final d = item.daysLeft;
      if (nearestDays == null || d < nearestDays) nearestDays = d;
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(14.r),
        decoration: BoxDecoration(
          color: colors.card,
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(color: colors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tr.orderTitle(order.displayNumber),
                        style: smallTextStyle.copyWith(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w800,
                          color: colors.textPrimary,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        tr.orderSummary(formatArabicDate(order.createdAt), order.booksCount),
                        style: smallTextStyle.copyWith(
                          fontSize: 12.sp,
                          color: colors.textGrey,
                        ),
                      ),
                    ],
                  ),
                ),
                OrderStatusChip(status: order.status),
              ],
            ),
            SizedBox(height: 12.h),
            Row(
              children: [
                for (final item in covers)
                  Padding(
                    padding: EdgeInsets.only(left: 8.w),
                    child: SizedBox(
                      width: 44.r,
                      height: 60.r,
                      child: BookCover(book: item.book),
                    ),
                  ),
                if (extra > 0)
                  Container(
                    width: 44.r,
                    height: 60.r,
                    margin: EdgeInsets.only(left: 8.w),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: colors.softTop,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Text(
                      '+$extra',
                      style: smallTextStyle.copyWith(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w800,
                        color: colors.primary,
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(height: 12.h),
            Row(
              children: [
                PaymentStatusChip(
                  paid: order.paymentStatus == PaymentStatus.paid,
                ),
                const Spacer(),
                if (!order.isArchived && nearestDays != null)
                  Text(
                    daysLeftText(nearestDays),
                    style: smallTextStyle.copyWith(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      color: colors.error,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}