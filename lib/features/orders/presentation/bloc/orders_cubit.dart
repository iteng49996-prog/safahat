import 'package:bloc/bloc.dart';
import 'package:safahat/core/errors/error_code.dart';
import 'package:safahat/core/errors/remote_excpetions.dart';
import 'package:safahat/core/state/state_value.dart';
import 'package:safahat/features/orders/domain/entities/order.dart';
import 'package:safahat/features/orders/domain/entities/order_status.dart';
import 'package:safahat/features/orders/domain/usecases/get_orders.dart';
import 'package:safahat/features/orders/domain/usecases/update_order_status.dart';
import 'package:safahat/features/orders/domain/usecases/update_payment_status.dart';
import 'orders_states.dart';

class OrdersCubit extends Cubit<OrdersState> {
  OrdersCubit({
    required GetOrders getOrders,
    required UpdateOrderStatus updateOrderStatus,
    required UpdatePaymentStatus updatePayment,
  })  : _getOrders = getOrders,
        _updateOrderStatus = updateOrderStatus,
        _updatePayment = updatePayment,
        super(const OrdersState());

  final GetOrders _getOrders;
  final UpdateOrderStatus _updateOrderStatus;
  final UpdatePaymentStatus _updatePayment;

  String _msg(Object e) => e is RemoteExceptions
      ? e.errorMsg
      : ErrorCode.APP_ERROR.getLocalizedMessage();

  Future<void> load() async {
    emit(state.copyWith(loadState: StateValue.loading));
    try {
      final orders = await _getOrders();
      if (isClosed) return;
      emit(state.copyWith(loadState: StateValue.loaded, orders: orders));
    } catch (e) {
      if (isClosed) return;
      emit(state.copyWith(loadState: StateValue.error, loadMessage: _msg(e)));
    }
  }

  void selectTab(OrdersTab tab) => emit(state.copyWith(tab: tab));

  void search(String query) => emit(state.copyWith(searchQuery: query));

  /// المستعير: تأكيد الاستلام
  Future<void> markAsReceived(Order order) =>
      updateStatus(order, OrderStatus.received);

  /// المالك: نقل الطلب للمرحلة اللي بعدها
  Future<void> advanceStatus(Order order) {
    final next = order.status.next;
    if (next == null) return Future.value();
    return updateStatus(order, next);
  }

  Future<void> updateStatus(Order order, OrderStatus status) {
    return _runAction(
      order.id,
      () => _updateOrderStatus(orderId: order.id, status: status),
    );
  }

  /// المالك فقط
  Future<void> updatePaymentStatus(Order order, PaymentStatus status) {
    return _runAction(
      order.id,
      () => _updatePayment(orderId: order.id, status: status),
    );
  }

  void clearActionMessage() => emit(state.copyWith(clearAction: true));

  Future<void> _runAction(
    int orderId,
    Future<Order> Function() request,
  ) async {
    emit(state.copyWith(updatingOrderId: orderId, clearAction: true));
    try {
      final updated = await request();
      if (isClosed) return;
      final list = [
        for (final o in state.orders) o.id == updated.id ? updated : o,
      ];
      emit(state.copyWith(orders: list, clearUpdating: true));
    } catch (e) {
      if (isClosed) return;
      emit(state.copyWith(clearUpdating: true, actionMessage: _msg(e)));
    }
  }
}
