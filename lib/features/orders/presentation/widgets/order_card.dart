import 'package:flutter/material.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/features/home/presentation/widgets/book_cover.dart';
import 'package:safahat/features/orders/domain/entities/order.dart';
import 'package:safahat/features/orders/domain/entities/order_status.dart';
import 'package:safahat/features/orders/presentation/utils/order_date_formatter.dart';
import 'order_chips.dart';

/// بطاقة الطلب في "الطلبات الحالية" (مطابقة لتصميم الصورة)
class OrderCard extends StatelessWidget {
  const OrderCard({super.key, required this.order, required this.onTap});

  final Order order;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    final covers = order.items.take(3).toList();
    final extra = order.items.length - covers.length;

    // أقرب موعد إرجاع
    int? nearestDays;
    for (final item in order.items) {
      final d = item.daysLeft;
      if (nearestDays == null || d < nearestDays) nearestDays = d;
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: colors.card,
          borderRadius: BorderRadius.circular(18),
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
                        'طلب رقم ${order.displayNumber}',
                        style: smallTextStyle.copyWith(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: colors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${formatArabicDate(order.createdAt)} · ${order.booksCount} كتب',
                        style: smallTextStyle.copyWith(
                          fontSize: 12,
                          color: colors.textGrey,
                        ),
                      ),
                    ],
                  ),
                ),
                OrderStatusChip(status: order.status),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                for (final item in covers)
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: SizedBox(
                      width: 44,
                      height: 60,
                      child: BookCover(book: item.book),
                    ),
                  ),
                if (extra > 0)
                  Container(
                    width: 44,
                    height: 60,
                    margin: const EdgeInsets.only(left: 8),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: colors.softTop,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '+$extra',
                      style: smallTextStyle.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: colors.primary,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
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
                      fontSize: 12,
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
