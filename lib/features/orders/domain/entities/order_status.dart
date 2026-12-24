/// حالة تنفيذ الطلب. القيم نفسها بالباك: preparing -> shipped -> received
enum OrderStatus {
  preparing('preparing', 'قيد التحضير'),
  shipped('shipped', 'تم الإرسال'),
  received('received', 'مستلمة');

  const OrderStatus(this.apiValue, this.label);

  /// القيمة اللي بتنبعت للباك
  final String apiValue;

  /// النص اللي بيظهر بالتطبيق
  final String label;

  static OrderStatus fromApi(String value) {
    return OrderStatus.values.firstWhere(
      (s) => s.apiValue == value,
      orElse: () => OrderStatus.preparing,
    );
  }

  /// الحالة اللي بعدها (نفس منطق الباك)
  OrderStatus? get next => switch (this) {
        OrderStatus.preparing => OrderStatus.shipped,
        OrderStatus.shipped => OrderStatus.received,
        OrderStatus.received => null,
      };
}

/// حالة الدفع. المالك بس بيغيّرها.
enum PaymentStatus {
  unpaid('unpaid', 'غير مدفوع'),
  paid('paid', 'مدفوع');

  const PaymentStatus(this.apiValue, this.label);

  final String apiValue;
  final String label;

  static PaymentStatus fromApi(String value) {
    return PaymentStatus.values.firstWhere(
      (s) => s.apiValue == value,
      orElse: () => PaymentStatus.unpaid,
    );
  }

  PaymentStatus get toggled =>
      this == PaymentStatus.paid ? PaymentStatus.unpaid : PaymentStatus.paid;
}
