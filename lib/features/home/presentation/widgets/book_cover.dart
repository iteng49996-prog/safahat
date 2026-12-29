import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';

import '../../domain/entities/book.dart';

class BookCover extends StatelessWidget {
  const BookCover({
    super.key,
    required this.book,
    this.isFavorite = false,
    this.onFavoriteTap,
  });

  final Book book;
  final bool isFavorite;
  final VoidCallback? onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18.r),
      child: Stack(
        fit: StackFit.expand,
        children: [
          _ScaledCover(book: book),
        if (onFavoriteTap != null)
            PositionedDirectional(
              top: 8.h,
              end: 8.w,
              child: _FavoriteButton(
                isFavorite: isFavorite,
                onTap: onFavoriteTap!,
              ),
            ),
        ],
      ),
    );
  }
}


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
          Align(
            alignment: AlignmentDirectional(0.5, -0.1),
            child: _Ring(size: 120.w),
          ),
          Align(
            alignment: AlignmentDirectional(0.5, -0.1),
            child: _Ring(size: 76.w),
          ),
          PositionedDirectional(
            start: 12.w,
            end: 12.w,
            bottom: 10.h,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  book.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: smallTextStyle.copyWith(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  book.author,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: smallTextStyle.copyWith(
                    fontSize: 11.sp,
                    color: Colors.white70,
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


class _FavoriteButton extends StatelessWidget {
  const _FavoriteButton({required this.isFavorite, required this.onTap});

  final bool isFavorite;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Material(
      color: colors.card,
      shape: const CircleBorder(),
      elevation: 2,
      shadowColor: const Color(0x33000000),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 36.r,
          height: 36.r,
          child: Icon(
            isFavorite
                ? Icons.favorite_rounded
                : Icons.favorite_border_rounded,
            size: 20.r,
            color: isFavorite ? colors.error : appSecondaryColor500,
          ),
        ),
      ),
    );
  }
}


class _ScaledCover extends StatelessWidget {
  const _ScaledCover({required this.book});

  final Book book;

  double get _designWidth => 150.w;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, size) {
        // العرض كافي (أو لسا صفر بأول frame): ارسمه عادي
        if (size.maxWidth <= 0 || size.maxWidth >= _designWidth) {
          return _GeneratedCover(book: book);
        }

        // إذا الارتفاع غير محدد منستعمل نسبة ثابتة
        final ratio =
            size.hasBoundedHeight ? size.maxHeight / size.maxWidth : 1.4;

        // إذا صغير، ارسمه كبير وصغّره بنفس النسبة
        return FittedBox(
          fit: BoxFit.fill,
          child: SizedBox(
            width: _designWidth,
            height: _designWidth * ratio,
            child: _GeneratedCover(book: book),
          ),
        );
      },
    );
  }
}
