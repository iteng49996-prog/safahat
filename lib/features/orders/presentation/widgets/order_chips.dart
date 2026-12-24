import 'package:flutter/material.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/features/orders/domain/entities/order_status.dart';

class _Pill extends StatelessWidget {
  const _Pill({
    required this.label,
    required this.background,
    required this.foreground,
  });

  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: smallTextStyle.copyWith(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: foreground,
          height: 1.2,
        ),
      ),
    );
  }
}

/// قيد التحضير (أصفر) / تم الإرسال (أزرق) / مستلمة (أخضر)
class OrderStatusChip extends StatelessWidget {
  const OrderStatusChip({super.key, required this.status, this.label});

  final OrderStatus status;

  /// نص مخصص (مثلاً "تم الإرجاع" بالأرشيف)
  final String? label;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final (background, foreground) = switch (status) {
      OrderStatus.preparing => (
          const Color(0xFFFFF4D6),
          const Color(0xFFB7791F),
        ),
      OrderStatus.shipped => (
          const Color(0xFFE3EBFF),
          const Color(0xFF2F5BEA),
        ),
      OrderStatus.received => (colors.successFill, colors.success),
    };
    return _Pill(
      label: label ?? status.label,
      background: background,
      foreground: foreground,
    );
  }
}

/// مدفوع (أخضر) / غير مدفوع (أحمر)
class PaymentStatusChip extends StatelessWidget {
  const PaymentStatusChip({super.key, required this.paid});

  final bool paid;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return _Pill(
      label: paid ? 'مدفوع' : 'غير مدفوع',
      background: paid ? colors.successFill : colors.errorChipFill,
      foreground: paid ? colors.success : colors.error,
    );
  }
}
