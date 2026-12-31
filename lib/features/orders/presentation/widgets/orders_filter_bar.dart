import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/features/orders/presentation/bloc/orders_states.dart';


class OrdersSearchField extends StatelessWidget {
  const OrdersSearchField({super.key, required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Container(
      height: 52.h,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(Icons.search_rounded, color: colors.textGrey, size: 22.r),
          SizedBox(width: 10.w),
          Expanded(
            child: TextField(
              onChanged: onChanged,
              textAlign: TextAlign.right,
              style: smallTextStyle.copyWith(
                fontSize: 14.sp,
                color: colors.textPrimary,
              ),
              decoration: InputDecoration(
                hintText: tr.searchOrders,
                hintStyle: smallTextStyle.copyWith(
                  fontSize: 14.sp,
                  color: colors.textGrey,
                ),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class OrdersTabs extends StatelessWidget {
  const OrdersTabs({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final OrdersTab selected;
  final ValueChanged<OrdersTab> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final tabs = <(OrdersTab, String)>[
      (OrdersTab.current, tr.currentOrders),
      (OrdersTab.archive, tr.archive),
    ];

    return Container(
      padding: EdgeInsets.all(4.r),
      decoration: BoxDecoration(
        color: colors.softTop,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          for (final (tab, label) in tabs)
            Expanded(
              child: GestureDetector(
                onTap: () => onSelected(tab),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  height: 44.h,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selected == tab ? colors.card : Colors.transparent,
                    borderRadius: BorderRadius.circular(12.r),
                    boxShadow: selected == tab
                        ? const [
                      BoxShadow(
                        color: Color(0x14000000),
                        blurRadius: 8,
                        offset: Offset(0, 2),
                      ),
                    ]
                        : null,
                  ),
                  child: Text(
                    label,
                    style: smallTextStyle.copyWith(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w700,
                      color: selected == tab ? colors.primary : colors.textGrey,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}