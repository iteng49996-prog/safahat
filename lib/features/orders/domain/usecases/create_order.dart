import 'package:safahat/features/orders/domain/entities/order.dart';
import 'package:safahat/features/orders/domain/repositories/orders_repository.dart';

class CreateOrder {
  CreateOrder(this._repository);

  final OrdersRepository _repository;

  Future<Order> call({
    required List<Map<String, dynamic>> items,
    String? paymentInfo,
    String? address,
    String? notes,
  }) => _repository.createOrder(
        items: items,
        paymentInfo: paymentInfo,
        address: address,
        notes: notes,
      );
}
