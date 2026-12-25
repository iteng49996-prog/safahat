import 'package:safahat/features/orders/data/datasources/orders_api_service.dart';
import 'package:safahat/features/orders/domain/entities/order.dart';
import 'package:safahat/features/orders/domain/entities/order_status.dart';
import 'package:safahat/features/orders/domain/repositories/orders_repository.dart';

class OrdersRepositoryImpl implements OrdersRepository {
  OrdersRepositoryImpl(this._api);

  final OrdersApiService _api;

  @override
  Future<List<Order>> getOrders() => _api.getOrders();

  @override
  Future<Order> createOrder({
    required List<Map<String, dynamic>> items,
    String? paymentInfo,
    String? address,
    String? notes,
  }) =>
      _api.createOrder(
        items: items,
        paymentInfo: paymentInfo,
        address: address,
        notes: notes,
      );

  @override
  Future<Order> updateStatus({
    required int orderId,
    required OrderStatus status,
  }) =>
      _api.updateStatus(orderId: orderId, status: status);

  @override
  Future<Order> updatePaymentStatus({
    required int orderId,
    required PaymentStatus status,
  }) =>
      _api.updatePaymentStatus(orderId: orderId, status: status);
}