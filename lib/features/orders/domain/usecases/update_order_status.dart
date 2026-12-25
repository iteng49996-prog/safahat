import 'package:safahat/features/orders/domain/entities/order.dart';
import 'package:safahat/features/orders/domain/entities/order_status.dart';
import 'package:safahat/features/orders/domain/repositories/orders_repository.dart';

class UpdateOrderStatus {
  UpdateOrderStatus(this._repository);

  final OrdersRepository _repository;

  Future<Order> call({
    required int orderId,
    required OrderStatus status,
  }) => _repository.updateStatus(orderId: orderId, status: status);
}
