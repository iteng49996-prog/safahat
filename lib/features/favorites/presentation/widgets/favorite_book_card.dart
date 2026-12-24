import 'package:flutter/material.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/core/routing/routing.dart';
import 'package:safahat/features/home/domain/entities/book.dart';
import 'package:safahat/features/home/presentation/utils/price_formatter.dart';
import 'package:safahat/features/home/presentation/widgets/book_cover.dart';

/// بطاقة كتاب في شبكة المفضلة (مطابقة للتصميم)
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
          const SizedBox(height: 10),
          Text(
            book.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: smallTextStyle.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: colors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(
                formatPrice(book.price),
                style: smallTextStyle.copyWith(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: colors.primary,
                ),
              ),
              const Spacer(),
              Text(
                book.isAvailable ? 'متوفر' : 'غير متوفر',
                style: smallTextStyle.copyWith(
                  fontSize: 12,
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
