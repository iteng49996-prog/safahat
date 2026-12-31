import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/core/routing/routing.dart';
import 'package:safahat/features/home/domain/entities/book.dart';
import 'package:safahat/features/home/presentation/utils/price_formatter.dart';
import 'package:safahat/features/home/presentation/widgets/book_cover.dart';

class FavoriteBookCard extends StatelessWidget {
  const FavoriteBookCard({
    super.key,
    required this.book,
    required this.onRemove,
  });

  final Book book;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return GestureDetector(
      onTap: () => Navigator.pushNamed(
        context,
        Routes.bookDetails,
        arguments: book,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: BookCover(
              book: book,
              isFavorite: true,
              onFavoriteTap: onRemove,
            ),
          ),
          SizedBox(height: 10.h),
          Text(
            book.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: smallTextStyle.copyWith(
              fontSize: 14.sp,
              fontWeight: FontWeight.w800,
              color: colors.textPrimary,
            ),
          ),
          SizedBox(height: 4.h),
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
                  fontWeight: FontWeight.w700,
                  color: book.isAvailable ? colors.success : colors.error,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}