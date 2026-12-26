import 'package:equatable/equatable.dart';
import 'package:safahat/core/state/state_value.dart';
import 'package:safahat/features/home/presentation/utils/search_normalizer.dart';
import 'package:safahat/features/orders/domain/entities/order.dart';


enum OrdersTab { current, archive }

class OrdersState extends Equatable {
  const OrdersState({
    this.loadState = StateValue.init,
    this.loadMessage = '',
    this.orders = const [],
    this.tab = OrdersTab.current,
    this.searchQuery = '',
    this.updatingOrderId,
    this.actionMessage,
  });

  final StateValue loadState;
  final String loadMessage;


  final List<Order> orders;

  final OrdersTab tab;
  final String searchQuery;


  final int? updatingOrderId;


  final String? actionMessage;

  String get _query => normalizeSearch(searchQuery).replaceAll('#', '');

  bool _itemMatches(OrderItem item, String q) =>
      normalizeSearch(item.book.title).contains(q) ||
      normalizeSearch(item.book.author).contains(q);


  List<Order> get currentOrders {
    final q = _query;
    return orders.where((o) {
      if (o.isArchived) return false;
      if (q.isEmpty) return true;
      return '${o.id}'.contains(q) || o.items.any((i) => _itemMatches(i, q));
    }).toList();
  }

  List<(Order, OrderItem)> get archivedItems {
    final q = _query;
    final result = <(Order, OrderItem)>[];
    for (final order in orders) {
      if (!order.isArchived) continue;
      for (final item in order.items) {
        if (q.isEmpty || _itemMatches(item, q)) {
          result.add((order, item));
        }
      }
    }
    return result;
  }

  OrdersState copyWith({
    StateValue? loadState,
    String? loadMessage,
    List<Order>? orders,
    OrdersTab? tab,
    String? searchQuery,
    int? updatingOrderId,
    bool clearUpdating = false,
    String? actionMessage,
    bool clearAction = false,
  }) {
    return OrdersState(
      loadState: loadState ?? this.loadState,
      loadMessage: loadMessage ?? this.loadMessage,
      orders: orders ?? this.orders,
      tab: tab ?? this.tab,
      searchQuery: searchQuery ?? this.searchQuery,
      updatingOrderId: clearUpdating
          ? null
          : (updatingOrderId ?? this.updatingOrderId),
      actionMessage:
          clearAction ? null : (actionMessage ?? this.actionMessage),
    );
  }

  @override
  List<Object?> get props => [
        loadState,
        loadMessage,
        orders,
        tab,
        searchQuery,
        updatingOrderId,
        actionMessage,
      ];
}
