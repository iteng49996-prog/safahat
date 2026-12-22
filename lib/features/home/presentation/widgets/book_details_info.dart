import 'package:flutter/material.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/features/home/domain/entities/book.dart';
import 'package:safahat/features/home/presentation/utils/price_formatter.dart';
import 'package:safahat/features/home/presentation/widgets/book_description.dart';
import 'package:safahat/features/home/presentation/widgets/book_info_chip.dart';
import 'package:safahat/features/home/presentation/widgets/book_quantity_box.dart';



class BookDetailsInfo extends StatelessWidget {
  const BookDetailsInfo({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Container(
      width: double.infinity,
      color: colors.softBottom,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
        decoration: BoxDecoration(
          color: colors.card,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(28),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // العنوان + السعر
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    book.title,
                    style: mainTextStyle.copyWith(
                      fontSize: 22,
                      color: colors.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    formatPrice(book.price),
                    style: smallTextStyle.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: colors.primary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              book.author,
              style: smallTextStyle.copyWith(
                fontSize: 14,
                color: colors.textGrey,
              ),
            ),
            const SizedBox(height: 14),

            Row(
              children: [
                if (book.categoryName != null) ...[
                  BookInfoChip(
                    text: book.categoryName!,
                    backgroundColor: colors.card,
                    textColor: colors.textPrimary,
                    borderColor: colors.chipBorder,
                  ),
                  const SizedBox(width: 8),
                ],
                BookInfoChip(
                  text: book.isAvailable ? 'متوفر' : 'غير متوفر',
                  backgroundColor: book.isAvailable
                      ? colors.successFill
                      : colors.errorChipFill,
                  textColor:
                  book.isAvailable ? colors.success : colors.error,
                ),
              ],
            ),
            const SizedBox(height: 16),

            BookQuantityBox(quantity: book.quantity),
            const SizedBox(height: 24),

            Text(
              'وصف الكتاب',
              style: mainTextStyle.copyWith(fontSize: 18, color: colors.textPrimary),
            ),
            const SizedBox(height: 10),
            BookDescription(description: book.description),
          ],
        ),
      ),
    );
  }
}