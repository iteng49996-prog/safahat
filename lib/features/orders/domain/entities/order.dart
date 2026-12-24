import 'package:safahat/features/home/domain/entities/book.dart';
import 'order_status.dart';

/// كتاب واحد داخل الطلب مع موعد إرجاعه
class OrderItem {
  const OrderItem({
    required this.id,
    required this.book,
    required this.quantity,
    required this.returnDate,
  });

  final int id;
  final Book book;
  final int quantity;
  final DateTime returnDate;

  /// الأيام المتبقية حتى الإرجاع (سالبة = متأخر)
  int get daysLeft {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final due = DateTime(returnDate.year, returnDate.month, returnDate.day);
    return due.difference(today).inDays;
  }
}

/// طلب كامل
class Order {
  const Order({
    required this.id,
    required this.status,
    required this.paymentStatus,
    required this.createdAt,
    required this.items,
    this.paymentInfo,
    this.latitude,
    this.longitude,
    this.borrowerName,
    this.borrowerPhone,
  });

  final int id;
  final OrderStatus status;
  final PaymentStatus paymentStatus;
  final DateTime createdAt;
  final List<OrderItem> items;
  final String? paymentInfo;
  final double? latitude;
  final double? longitude;

  /// بيجوا بس لما المالك يشوف الطلب
  final String? borrowerName;
  final String? borrowerPhone;

  /// الطلبات المستلمة بتروح للأرشيف
  bool get isArchived => status == OrderStatus.received;

  int get booksCount => items.length;

  num get totalPrice =>
      items.fold<num>(0, (sum, item) => sum + item.book.price * item.quantity);

  /// رقم الطلب بالشكل اللي بالتصميم: #1024
  String get displayNumber => '#$id';
}
