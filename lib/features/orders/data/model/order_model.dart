import 'package:safahat/features/home/data/model/book_model.dart';
import 'package:safahat/features/orders/domain/entities/order.dart';
import 'package:safahat/features/orders/domain/entities/order_status.dart';

/// تحويل JSON الطلب القادم من /orders
class OrderModel extends Order {
  const OrderModel({
    required super.id,
    required super.status,
    required super.paymentStatus,
    required super.createdAt,
    required super.items,
    super.paymentInfo,
    super.latitude,
    super.longitude,
    super.borrowerName,
    super.borrowerPhone,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    final user = json['user'];
    final rawItems = (json['items'] as List?) ?? const [];

    return OrderModel(
      id: json['id'] as int,
      status: OrderStatus.fromApi(json['status'] as String? ?? ''),
      paymentStatus:
          PaymentStatus.fromApi(json['payment_status'] as String? ?? ''),
      createdAt: DateTime.parse(json['created_at'] as String),
      paymentInfo: json['payment_info'] as String?,
      latitude: double.tryParse('${json['latitude'] ?? ''}'),
      longitude: double.tryParse('${json['longitude'] ?? ''}'),
      borrowerName: user is Map ? user['name'] as String? : null,
      borrowerPhone: user is Map ? user['phone'] as String? : null,
      items: rawItems
          .map((e) => OrderItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class OrderItemModel extends OrderItem {
  const OrderItemModel({
    required super.id,
    required super.book,
    required super.quantity,
    required super.returnDate,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    return OrderItemModel(
      id: json['id'] as int,
      book: BookModel.fromJson(json['book'] as Map<String, dynamic>),
      quantity: json['quantity'] as int? ?? 1,
      returnDate: DateTime.parse(json['return_date'] as String),
    );
  }
}
