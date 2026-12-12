import 'package:flutter/material.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/features/home/domain/entities/book.dart';
import 'package:safahat/features/home/presentation/utils/price_formatter.dart';
import 'package:safahat/features/home/presentation/widgets/book_description.dart';
import 'package:safahat/features/home/presentation/widgets/book_info_chip.dart';
import 'package:safahat/features/home/presentation/widgets/book_quantity_box.dart';

import '../../../../core/resources/colors_and_styles.dart' as BookDetailsColors;

class BookDetailsInfo extends StatelessWidget {
  const BookDetailsInfo({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: BookDetailsColors.bottom,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
        decoration: const BoxDecoration(
          color: appWhiteColor,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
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
                      color: appNavyColor,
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
                      color: appPrimaryColor600,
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
                color: appTextGreyColor,
              ),
            ),
            const SizedBox(height: 14),

            Row(
              children: [
                if (book.categoryName != null) ...[
                  BookInfoChip(
                    text: book.categoryName!,
                    backgroundColor: appWhiteColor,
                    textColor: appNavyColor,
                    borderColor: const Color(0xFFDADCE6),
                  ),
                  const SizedBox(width: 8),
                ],
                BookInfoChip(
                  text: book.isAvailable ? 'متوفر' : 'غير متوفر',
                  backgroundColor: book.isAvailable
                      ? const Color(0xFFE3F6F0)
                      : const Color(0xFFFDE8E8),
                  textColor:
                  book.isAvailable ? BookDetailsColors.green : appErrorColor,
                ),
              ],
            ),
            const SizedBox(height: 16),

            BookQuantityBox(quantity: book.quantity),
            const SizedBox(height: 24),

            Text(
              'وصف الكتاب',
              style: mainTextStyle.copyWith(fontSize: 18, color: appNavyColor),
            ),
            const SizedBox(height: 10),
            BookDescription(description: book.description),
          ],
        ),
      ),
    );
  }
}