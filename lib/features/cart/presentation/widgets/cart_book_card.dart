import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/features/cart/domain/entities/cart_item.dart';
import 'package:safahat/features/home/presentation/widgets/book_cover.dart';
import 'package:safahat/features/orders/presentation/utils/order_date_formatter.dart';

class CartBookCard extends StatelessWidget {
  const CartBookCard({
    super.key,
    required this.item,
    required this.onRemove,
    required this.onPickDate,
  });

  final CartItem item;
  final VoidCallback onRemove;
  final VoidCallback onPickDate;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final book = item.book;
    final hasDate = item.returnDate != null;

    return Container(
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: colors.border),
      ),
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(
                width: 56.w,
                height: 78.h,
                child: BookCover(book: book),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      book.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: smallTextStyle.copyWith(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w800,
                        color: colors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      book.author,
                      style: smallTextStyle.copyWith(
                        fontSize: 12.sp,
                        color: colors.textGrey,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: onRemove,
                icon: Icon(Icons.delete_outline_rounded, color: colors.error),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          InkWell(
            borderRadius: BorderRadius.circular(14.r),
            onTap: onPickDate,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: colors.background,
                borderRadius: BorderRadius.circular(14.r),
                border: Border.all(
                  color: hasDate ? colors.primary : colors.border,
                ),
              ),
              child: Row(
                children: [
                  Icon(Icons.calendar_today_outlined,
                      size: 18.r, color: colors.primary),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tr.returnDate,
                          style: smallTextStyle.copyWith(
                            fontSize: 11.sp,
                            color: colors.textGrey,
                          ),
                        ),
                        Text(
                          hasDate
                              ? formatArabicDate(item.returnDate!)
                              : tr.chooseReturnDate,
                          style: smallTextStyle.copyWith(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700,
                            color: hasDate
                                ? colors.textPrimary
                                : colors.textGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
