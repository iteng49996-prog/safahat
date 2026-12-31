import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/features/orders/domain/entities/order_status.dart';


class OrderStatusTimeline extends StatelessWidget {
  const OrderStatusTimeline({super.key, required this.status});

  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    final current = status.index;
    final steps = <(IconData, String, String)>[
      (Icons.check_rounded, tr.statusPreparing, tr.orderPrepared),
      (Icons.inventory_2_outlined, tr.statusShipped, tr.orderOnWay),
      (Icons.check_circle_outline_rounded, tr.statusReceived, tr.awaitingConfirm),
    ];

    return Column(
      children: [
        for (var i = 0; i < steps.length; i++)
          _TimelineRow(
            icon: steps[i].$1,
            title: steps[i].$2,
            subtitle: steps[i].$3,
            done: i <= current,
            isLast: i == steps.length - 1,
          ),
      ],
    );
  }
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.done,
    required this.isLast,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool done;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final lineColor = done ? colors.primary : colors.border;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              Container(
                width: 36.r,
                height: 36.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: done ? colors.primary : colors.card,
                  border: Border.all(color: lineColor, width: 1.5),
                ),
                child: Icon(
                  icon,
                  size: 18.r,
                  color: done ? Colors.white : colors.textGrey,
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(width: 2.w, color: lineColor),
                ),
            ],
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: 6.h, bottom: isLast ? 0 : 22.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: smallTextStyle.copyWith(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w700,
                      color: done ? colors.textPrimary : colors.textGrey,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    subtitle,
                    style: smallTextStyle.copyWith(
                      fontSize: 12.sp,
                      color: colors.textGrey,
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