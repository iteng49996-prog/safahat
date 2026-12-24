import 'package:flutter/material.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/features/home/presentation/widgets/book_cover.dart';
import 'package:safahat/features/orders/domain/entities/order.dart';
import 'package:safahat/features/orders/presentation/utils/order_date_formatter.dart';
import 'order_chips.dart';

/// سطر كتاب في الأرشيف (مطابق لتصميم "الأرشيف")
class ArchiveBookCard extends StatelessWidget {
  const ArchiveBookCard({
    super.key,
    required this.order,
    required this.item,
    required this.onTap,
  });

  final Order order;
  final OrderItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: colors.card,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: colors.border),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: 56,
              height: 78,
              child: BookCover(book: item.book),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.book.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: smallTextStyle.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: colors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.book.author,
                    style: smallTextStyle.copyWith(
                      fontSize: 12,
                      color: colors.textGrey,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'استلام ${formatArabicDate(order.createdAt)}',
                    style: smallTextStyle.copyWith(
                      fontSize: 12,
                      color: colors.textGrey,
                    ),
                  ),
                  Text(
                    'إرجاع ${formatArabicDate(item.returnDate)}',
                    style: smallTextStyle.copyWith(
                      fontSize: 12,
                      color: colors.textGrey,
                    ),
                  ),
                  const SizedBox(height: 10),
                  OrderStatusChip(
                    status: order.status,
                    label: 'تم الإرجاع',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
