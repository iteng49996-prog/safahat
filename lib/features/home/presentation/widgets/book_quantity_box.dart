import 'package:flutter/material.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';

class BookQuantityBox extends StatelessWidget {
  const BookQuantityBox({super.key, required this.quantity});

  final int quantity;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [colors.softTop, colors.softBottom],
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Text(
            'الكمية المتوفرة: $quantity',
            style: smallTextStyle.copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: colors.textPrimary,
            ),
          ),
          const Spacer(),
          Icon(
            Icons.menu_book_outlined,
            color: colors.primary,
            size: 24,
          ),
        ],
      ),
    );
  }
}