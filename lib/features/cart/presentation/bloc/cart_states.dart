import 'package:equatable/equatable.dart';
import 'package:safahat/core/state/state_value.dart';
import 'package:safahat/features/cart/domain/entities/cart_item.dart';

class CartState extends Equatable {
  const CartState({
    this.items = const [],
    this.submitState = StateValue.init,
    this.submitMessage = '',
    this.createdOrderId,
  });

  /// الكتب الموجودة بالطلبية
  final List<CartItem> items;

  /// حالة إرسال الطلب
  final StateValue submitState;
  final String submitMessage;

  /// بيتعبّى بعد نجاح الإرسال، والصفحة بتنتقل لشاشة النجاح
  final int? createdOrderId;

  int get count => items.length;

  num get total => items.fold<num>(0, (sum, item) => sum + item.book.price);

  bool get allHaveReturnDate => items.every((i) => i.returnDate != null);

  bool get isSubmitting => submitState == StateValue.loading;

  CartState copyWith({
    List<CartItem>? items,
    StateValue? submitState,
    String? submitMessage,
    int? createdOrderId,
    bool clearCreatedOrder = false,
  }) {
    return CartState(
      items: items ?? this.items,
      submitState: submitState ?? this.submitState,
      submitMessage: submitMessage ?? this.submitMessage,
      createdOrderId:
          clearCreatedOrder ? null : (createdOrderId ?? this.createdOrderId),
    );
  }

  @override
  List<Object?> get props =>
      [items, submitState, submitMessage, createdOrderId];
}
