import 'package:safahat/features/orders/domain/entities/order.dart';
import 'package:safahat/features/orders/domain/entities/order_status.dart';
import 'package:safahat/features/orders/domain/repositories/orders_repository.dart';

class UpdatePaymentStatus {
  UpdatePaymentStatus(this._repository);

  final OrdersRepository _repository;

  Future<Order> call({
    required int orderId,
    required PaymentStatus status,
  }) => _repository.updatePaymentStatus(orderId: orderId, status: status);
}
