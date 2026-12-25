import 'package:safahat/features/orders/domain/entities/order.dart';
import 'package:safahat/features/orders/domain/entities/order_status.dart';

abstract class OrdersRepository {
  Future<List<Order>> getOrders();

  Future<Order> createOrder({
    required List<Map<String, dynamic>> items,
    String? paymentInfo,
    String? address,
    String? notes,
  });

  Future<Order> updateStatus({
    required int orderId,
    required OrderStatus status,
  });

  Future<Order> updatePaymentStatus({
    required int orderId,
    required PaymentStatus status,
  });
}