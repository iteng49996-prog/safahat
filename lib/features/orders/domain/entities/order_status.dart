import 'package:safahat/core/localization/tr.dart';

enum OrderStatus {
  preparing('preparing'),
  shipped('shipped'),
  received('received');

  const OrderStatus(this.apiValue);

  final String apiValue;

  String get label => switch (this) {
        OrderStatus.preparing => tr.statusPreparing,
        OrderStatus.shipped => tr.statusShipped,
        OrderStatus.received => tr.statusReceived,
      };

  static OrderStatus fromApi(String value) {
    return OrderStatus.values.firstWhere(
      (s) => s.apiValue == value,
      orElse: () => OrderStatus.preparing,
    );
  }


  OrderStatus? get next => switch (this) {
        OrderStatus.preparing => OrderStatus.shipped,
        OrderStatus.shipped => OrderStatus.received,
        OrderStatus.received => null,
      };
}


enum PaymentStatus {
  unpaid('unpaid'),
  paid('paid');

  const PaymentStatus(this.apiValue);

  final String apiValue;
  String get label =>
      this == PaymentStatus.paid ? tr.paymentPaid : tr.paymentUnpaid;

  static PaymentStatus fromApi(String value) {
    return PaymentStatus.values.firstWhere(
      (s) => s.apiValue == value,
      orElse: () => PaymentStatus.unpaid,
    );
  }

  PaymentStatus get toggled =>
      this == PaymentStatus.paid ? PaymentStatus.unpaid : PaymentStatus.paid;
}
