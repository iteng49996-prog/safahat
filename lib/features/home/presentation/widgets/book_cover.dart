import 'package:flutter/material.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';

import '../../domain/entities/book.dart';

class BookCover extends StatelessWidget {
  const BookCover({
    super.key,
    required this.book,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  final Book book;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Stack(
        fit: StackFit.expand,
        children: [
          _CoverBackground(book: book),
          const PositionedDirectional(top: 8, start: 8, child: _LogoBadge()),
          PositionedDirectional(
            top: 8,
            end: 8,
            child: _FavoriteButton(
              isFavorite: isFavorite,
              onTap: onFavoriteTap,
            ),
          ),
          PositionedDirectional(
            bottom: 8,
            end: 8,
            child: _RatingBadge(rating: book.rating),
          ),
        ],
      ),
    );
  }
}

class _CoverBackground extends StatelessWidget {
  const _CoverBackground({required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    final url = book.coverUrl;
    if (url != null && url.isNotEmpty) {
      return Image.network(
        url,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _GeneratedCover(book: book),
      );
    }
    return _GeneratedCover(book: book);
  }
}

/// غلاف بتدرج لوني لما ما يكون في صورة من الباك اند.
class _GeneratedCover extends StatelessWidget {
  const _GeneratedCover({required this.book});

  final Book book;

  static const _palette = [
    [Color(0xFFFF9E5C), Color(0xFFE8603C)],
    [Color(0xFF4A3E91), Color(0xFF2A7F9E)],
    [Color(0xFFD9577A), Color(0xFF8A4A9E)],
    [Color(0xFF5A52D5), Color(0xFF2E2A7A)],
    [Color(0xFF2FA4C7), Color(0xFF4A5BB5)],
    [Color(0xFF6A4BB0), Color(0xFF3A307D)],
  ];

  @override
  Widget build(BuildContext context) {
    final colors = _palette[book.id % _palette.length];

    return DecoratedBox(
      decoration: BoxDecoration(gradient: buildGradient(colors)),
      child: Stack(
        fit: StackFit.expand,
        children: [
          const Align(
            alignment: AlignmentDirectional(0.5, -0.1),
            child: _Ring(size: 120),
          ),
          const Align(
            alignment: AlignmentDirectional(0.5, -0.1),
            child: _Ring(size: 76),
          ),
          PositionedDirectional(
            start: 12,
            end: 12,
            bottom: 10,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  book.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: smallTextStyle.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 2),
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 52),
                  child: Text(
                    book.author,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: smallTextStyle.copyWith(
                      fontSize: 11,
                      color: Colors.white70,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Ring extends StatelessWidget {
  const _Ring({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white24, width: 1.5),
      ),
    );
  }
}

class _LogoBadge extends StatelessWidget {
  const _LogoBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 30,
      height: 30,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white24,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white54),
      ),
      child: Text(
        'ص',
        style: smallTextStyle.copyWith(
          fontSize: 14,
          fontWeight: FontWeight.w800,
          color: Colors.white,
          height: 1.1,
        ),
      ),
    );
  }
}

class _FavoriteButton extends StatelessWidget {
  const _FavoriteButton({required this.isFavorite, required this.onTap});

  final bool isFavorite;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: appWhiteColor,
      shape: const CircleBorder(),
      elevation: 2,
      shadowColor: const Color(0x33000000),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 36,
          height: 36,
          child: Icon(
            isFavorite
                ? Icons.favorite_rounded
                : Icons.favorite_border_rounded,
            size: 20,
            color: isFavorite ? appErrorColor : appSecondaryColor500,
          ),
        ),
      ),
    );
  }
}

class _RatingBadge extends StatelessWidget {
  const _RatingBadge({required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: appAccentColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star_rounded, size: 12, color: appNavyColor),
          const SizedBox(width: 2),
          Text(
            rating.toStringAsFixed(1),
            style: smallTextStyle.copyWith(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: appNavyColor,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}
