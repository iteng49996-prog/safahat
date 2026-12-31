import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/features/home/presentation/widgets/book_cover.dart';
import 'package:safahat/features/orders/domain/entities/order.dart';
import 'package:safahat/features/orders/presentation/utils/order_date_formatter.dart';
import 'order_chips.dart';



class ArchiveBookCard extends StatelessWidget {
  const ArchiveBookCard({
    super.key,
    required this.order,
    required this.item,
    required this.onTap,
  });

  final Order order;
  final OrderItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(14.r),
        decoration: BoxDecoration(
          color: colors.card,
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(color: colors.border),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: 56.r,
              height: 78.r,
              child: BookCover(book: item.book),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.book.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: smallTextStyle.copyWith(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w800,
                      color: colors.textPrimary,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    item.book.author,
                    style: smallTextStyle.copyWith(
                      fontSize: 12.sp,
                      color: colors.textGrey,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    tr.receivedOn(formatArabicDate(order.createdAt)),
                    style: smallTextStyle.copyWith(
                      fontSize: 12.sp,
                      color: colors.textGrey,
                    ),
                  ),
                  Text(
                    tr.returnedOn(formatArabicDate(item.returnDate)),
                    style: smallTextStyle.copyWith(
                      fontSize: 12.sp,
                      color: colors.textGrey,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  OrderStatusChip(
                    status: order.status,
                    label: tr.returned,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}