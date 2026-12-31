import '../utils/category_label.dart';
import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
        padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 24.h),
        decoration: BoxDecoration(
          color: colors.card,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(28.r),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    book.title,
                    style: mainTextStyle.copyWith(
                      fontSize: 22.sp,
                      color: colors.textPrimary,
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Padding(
                  padding: EdgeInsets.only(top: 6.h),
                  child: Text(
                    formatPrice(book.price),
                    style: smallTextStyle.copyWith(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w800,
                      color: colors.primary,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 4.h),
            Text(
              book.author,
              style: smallTextStyle.copyWith(
                fontSize: 14.sp,
                color: colors.textGrey,
              ),
            ),
            SizedBox(height: 14.h),

            Row(
              children: [
                if (book.categoryName != null) ...[
                  BookInfoChip(
                    text: categoryLabel(book.categoryName!),
                    backgroundColor: colors.card,
                    textColor: colors.textPrimary,
                    borderColor: colors.chipBorder,
                  ),
                  SizedBox(width: 8.w),
                ],
                BookInfoChip(
                  text: book.isAvailable ? tr.available : tr.unavailable,
                  backgroundColor: book.isAvailable
                      ? colors.successFill
                      : colors.errorChipFill,
                  textColor:
                  book.isAvailable ? colors.success : colors.error,
                ),
              ],
            ),
            SizedBox(height: 16.h),

            BookQuantityBox(quantity: book.quantity),
            SizedBox(height: 24.h),

            Text(
              tr.bookDescription,
              style: mainTextStyle.copyWith(fontSize: 18.sp, color: colors.textPrimary),
            ),
            SizedBox(height: 10.h),
            BookDescription(description: book.description),
          ],
        ),
      ),
    );
  }
}