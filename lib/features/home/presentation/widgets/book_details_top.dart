import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/features/home/domain/entities/book.dart';
import 'package:safahat/features/home/presentation/widgets/book_cover.dart';

class BookDetailsTop extends StatelessWidget {
  const BookDetailsTop({
    super.key,
    required this.book,
    required this.isFavorite,
    required this.onFavoriteTap,
    required this.onBackTap,
  });

  final Book book;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  final VoidCallback onBackTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [colors.softTop, colors.softBottom],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: onBackTap,
                    child: Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: colors.textPrimary,
                      size: 22.r,
                    ),
                  ),
                  GestureDetector(
                    onTap: onFavoriteTap,
                    child: Container(
                      width: 44.r,
                      height: 44.r,
                      decoration: BoxDecoration(
                        color: colors.card,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isFavorite
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        color: isFavorite ? colors.error : colors.textPrimary,
                        size: 24.r,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 8.h),
            Container(
              width: 200.w,
              height: 260.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18.r),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x40242A6B),
                    blurRadius: 24.r,
                    offset: Offset(0, 12),
                  ),
                ],
              ),
              child: BookCover(book: book),
            ),
            SizedBox(height: 28.h),
          ],
        ),
      ),
    );
  }
}