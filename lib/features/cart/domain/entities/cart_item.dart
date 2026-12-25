import 'package:safahat/features/home/domain/entities/book.dart';

class CartItem {
  const CartItem({required this.book, this.returnDate});

  final Book book;
  final DateTime? returnDate;

  CartItem copyWith({DateTime? returnDate}) {
    return CartItem(book: book, returnDate: returnDate ?? this.returnDate);
  }
}
