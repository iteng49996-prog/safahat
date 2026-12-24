import 'package:bloc/bloc.dart';
import 'package:safahat/core/errors/error_code.dart';
import 'package:safahat/core/errors/remote_excpetions.dart';
import 'package:safahat/features/orders/data/datasources/orders_api_service.dart';
import 'package:safahat/core/state/state_value.dart';
import 'package:safahat/features/cart/domain/entities/cart_item.dart';
import 'package:safahat/features/home/domain/entities/book.dart';
import 'package:safahat/features/orders/presentation/utils/order_date_formatter.dart';
import 'cart_states.dart';

/// الطلبية المؤقتة قبل ما تنرسل للباك
class CartCubit extends Cubit<CartState> {
  CartCubit({required OrdersApiService orderApiService})
      : _api = orderApiService,
        super(const CartState());

  final OrdersApiService _api;

  String _msg(Object e) => e is RemoteExceptions
      ? e.errorMsg
      : ErrorCode.APP_ERROR.getLocalizedMessage();

  /// زر "إضافة إلى الطلبية" بصفحة الكتاب.
  /// بيرجّع رسالة قصيرة تنعرض للمستخدم.
  String addBook(Book book) {
    if (!book.isAvailable) return 'هذا الكتاب غير متوفر حالياً';
    if (state.items.any((i) => i.book.id == book.id)) {
      return 'الكتاب موجود بالطلبية مسبقاً';
    }
    emit(state.copyWith(items: [...state.items, CartItem(book: book)]));
    return 'تمت إضافة الكتاب إلى الطلبية';
  }

  void removeBook(int bookId) {
    emit(state.copyWith(
      items: state.items.where((i) => i.book.id != bookId).toList(),
    ));
  }

  /// موعد الإرجاع لكل كتاب بشكل منفصل
  void setReturnDate(int bookId, DateTime date) {
    emit(state.copyWith(items: [
      for (final item in state.items)
        item.book.id == bookId ? item.copyWith(returnDate: date) : item,
    ]));
  }

  /// إرسال الطلب للباك
  Future<void> submitOrder({String address = '', String notes = ''}) async {
    if (state.items.isEmpty || state.isSubmitting) return;

    if (!state.allHaveReturnDate) {
      // حتى تنعرض الرسالة كل مرة، مو أول مرة بس.
      emit(state.copyWith(submitState: StateValue.init));
      emit(state.copyWith(
        submitState: StateValue.error,
        submitMessage: 'حدّد موعد الإرجاع لكل كتاب',
      ));
      return;
    }

    emit(state.copyWith(submitState: StateValue.loading));
    try {
      final order = await _api.createOrder(
        items: [
          for (final item in state.items)
            {
              'book_id': item.book.id,
              'quantity': 1,
              'return_date': toApiDate(item.returnDate!),
            },
        ],
        paymentInfo: 'الدفع عند الاستلام',
        address: address,
        notes: notes,
      );
      if (isClosed) return;
      emit(state.copyWith(
        submitState: StateValue.loaded,
        items: const [],
        createdOrderId: order.id,
      ));
    } catch (e) {
      if (isClosed) return;
      emit(state.copyWith(
        submitState: StateValue.error,
        submitMessage: _msg(e),
      ));
    }
  }

  /// تنظيف رقم الطلب بعد ما الصفحة تنتقل (حتى ما تنفتح مرتين)
  void clearCreatedOrder() => emit(state.copyWith(clearCreatedOrder: true));
}
