import 'package:safahat/features/orders/domain/entities/order.dart';
import 'package:safahat/features/orders/domain/repositories/orders_repository.dart';

class GetOrders {
  GetOrders(this._repository);

  final OrdersRepository _repository;

  Future<List<Order>> call() => _repository.getOrders();
}
