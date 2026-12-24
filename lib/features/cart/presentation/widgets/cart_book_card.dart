import 'package:flutter/material.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/features/cart/domain/entities/cart_item.dart';
import 'package:safahat/features/home/presentation/widgets/book_cover.dart';
import 'package:safahat/features/orders/presentation/utils/order_date_formatter.dart';

/// كتاب بالطلبية: زر حذف + غلاف + اسم + حقل موعد الإرجاع (تصميم شاشة الطلبية)
class CartBookCard extends StatelessWidget {
  const CartBookCard({
    super.key,
    required this.item,
    required this.onRemove,
    required this.onPickDate,
  });

  final CartItem item;
  final VoidCallback onRemove;
  final VoidCallback onPickDate;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final book = item.book;
    final hasDate = item.returnDate != null;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.border),
      ),
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(
                width: 56,
                height: 78,
                child: BookCover(book: book),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      book.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: smallTextStyle.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: colors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      book.author,
                      style: smallTextStyle.copyWith(
                        fontSize: 12,
                        color: colors.textGrey,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: onRemove,
                icon: Icon(Icons.delete_outline_rounded, color: colors.error),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // حقل موعد الإرجاع: لكل كتاب تاريخ منفصل
          InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: onPickDate,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: colors.background,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: hasDate ? colors.primary : colors.border,
                ),
              ),
              child: Row(
                children: [
                  Icon(Icons.calendar_today_outlined,
                      size: 18, color: colors.primary),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'موعد الإرجاع',
                          style: smallTextStyle.copyWith(
                            fontSize: 11,
                            color: colors.textGrey,
                          ),
                        ),
                        Text(
                          hasDate
                              ? formatArabicDate(item.returnDate!)
                              : 'اختر موعد الإرجاع',
                          style: smallTextStyle.copyWith(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: hasDate
                                ? colors.textPrimary
                                : colors.textGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
