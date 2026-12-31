import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import '../../domain/entities/book.dart';
import '../utils/price_formatter.dart';
import 'book_cover.dart';

class BookCard extends StatelessWidget {
  const BookCard({
    super.key,
    required this.book,
    required this.isFavorite,
    required this.onFavoriteTap,
    this.onTap,
  });

  final Book book;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  final VoidCallback? onTap;

  

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Material(
      color: colors.card,
      borderRadius: BorderRadius.circular(22.r),
      elevation: 3,
      shadowColor: const Color(0x1F242A6B),
      child: InkWell(
        borderRadius: BorderRadius.circular(22.r),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(8.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: BookCover(
                  book: book,
                  isFavorite: isFavorite,
                  onFavoriteTap: onFavoriteTap,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                book.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: smallTextStyle.copyWith(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w700,
                  color: colors.textPrimary,
                ),
              ),
              Text(
                book.author,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: smallTextStyle.copyWith(
                  fontSize: 12.sp,
                  color: colors.textGrey,
                ),
              ),
              SizedBox(height: 6.h),
              Row(
                children: [
                  Text(
                    formatPrice(book.price),
                    style: smallTextStyle.copyWith(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w800,
                      color: colors.primary,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    book.isAvailable ? tr.available : tr.unavailable,
                    style: smallTextStyle.copyWith(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      color: book.isAvailable ? colors.success : colors.error,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
