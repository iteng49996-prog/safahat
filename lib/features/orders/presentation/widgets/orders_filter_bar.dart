import 'package:flutter/material.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/features/orders/presentation/bloc/orders_states.dart';

/// حقل البحث: "ابحث باسم الكتاب أو المؤلف"
class OrdersSearchField extends StatelessWidget {
  const OrdersSearchField({super.key, required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(16),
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
          Icon(Icons.search_rounded, color: colors.textGrey, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              onChanged: onChanged,
              textAlign: TextAlign.right,
              style: smallTextStyle.copyWith(
                fontSize: 14,
                color: colors.textPrimary,
              ),
              decoration: InputDecoration(
                hintText: 'ابحث باسم الكتاب أو المؤلف',
                hintStyle: smallTextStyle.copyWith(
                  fontSize: 14,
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

/// تبويبين: الطلبات الحالية (يمين) / الأرشيف (يسار) - الصفحة RTL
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
    const tabs = <(OrdersTab, String)>[
      (OrdersTab.current, 'الطلبات الحالية'),
      (OrdersTab.archive, 'الأرشيف'),
    ];

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: colors.softTop,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          for (final (tab, label) in tabs)
            Expanded(
              child: GestureDetector(
                onTap: () => onSelected(tab),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selected == tab ? colors.card : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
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
                      fontSize: 15,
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
