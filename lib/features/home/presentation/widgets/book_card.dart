import 'package:flutter/material.dart';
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

  static const _availableColor = Color(0xFF1E9E6A);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: appWhiteColor,
      borderRadius: BorderRadius.circular(22),
      elevation: 3,
      shadowColor: const Color(0x1F242A6B),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(8),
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
              const SizedBox(height: 8),
              Text(
                book.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: smallTextStyle.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: appNavyColor,
                ),
              ),
              Text(
                book.author,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: smallTextStyle.copyWith(
                  fontSize: 12,
                  color: appTextGreyColor,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Text(
                    formatPrice(book.price),
                    style: smallTextStyle.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: appPrimaryColor600,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    book.isAvailable ? 'متوفر' : 'غير متوفر',
                    style: smallTextStyle.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: book.isAvailable ? _availableColor : appErrorColor,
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
