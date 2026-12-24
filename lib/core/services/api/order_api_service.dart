import 'package:dio/dio.dart';
import 'package:safahat/core/errors/error_code.dart';
import 'package:safahat/core/errors/error_handler.dart';
import 'package:safahat/core/errors/remote_excpetions.dart';
import 'package:safahat/features/orders/data/model/order_model.dart';
import 'package:safahat/features/orders/domain/entities/order_status.dart';

/// كل الطلبات مع الباك اند (نفس أسلوب HomeApiService)
class OrderApiService {
  OrderApiService(this._dio);

  final Dio _dio;

  static final Options _auth = Options(extra: {'requiresToken': true});

  /// المستعير يشوف طلباته، والمالك يشوف كل الطلبات (الباك بيحدد حسب الدور)
  Future<List<OrderModel>> getOrders() async {
    try {
      final res = await _dio.get('/orders', options: _auth);
      return (res.data as List)
          .map((e) => OrderModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw _handle(e);
    }
  }

  /// items: [{'book_id': 1, 'quantity': 1, 'return_date': '2027-01-25'}]
  Future<OrderModel> createOrder({
    required List<Map<String, dynamic>> items,
    String? paymentInfo,
    String? address,
    String? notes,
  }) async {
    try {
      final res = await _dio.post(
        '/orders',
        data: {
          'items': items,
          if (paymentInfo != null && paymentInfo.isNotEmpty)
            'payment_info': paymentInfo,
          // ملاحظة: الباك الحالي ما عنده أعمدة للعنوان والملاحظات،
          // فبيتجاهلهم لحد ما نضيف migration إلها.
          if (address != null && address.isNotEmpty) 'address': address,
          if (notes != null && notes.isNotEmpty) 'notes': notes,
        },
        options: _auth,
      );
      return OrderModel.fromJson(res.data as Map<String, dynamic>);
    } catch (e) {
      throw _handle(e);
    }
  }

  /// PATCH /orders/{id}/status
  Future<OrderModel> updateStatus({
    required int orderId,
    required OrderStatus status,
  }) async {
    try {
      final res = await _dio.patch(
        '/orders/$orderId/status',
        data: {'status': status.apiValue},
        options: _auth,
      );
      return OrderModel.fromJson(res.data as Map<String, dynamic>);
    } catch (e) {
      throw _handle(e);
    }
  }

  /// PATCH /orders/{id}/payment-status (المالك فقط)
  Future<OrderModel> updatePaymentStatus({
    required int orderId,
    required PaymentStatus status,
  }) async {
    try {
      final res = await _dio.patch(
        '/orders/$orderId/payment-status',
        data: {'payment_status': status.apiValue},
        options: _auth,
      );
      return OrderModel.fromJson(res.data as Map<String, dynamic>);
    } catch (e) {
      throw _handle(e);
    }
  }

  /// الباك بيرجع أخطاء الـ validation بشكل errors: {field: [رسالة]}
  /// فبناخد أول رسالة منها بدل "The given data was invalid".
  RemoteExceptions _handle(Object e) {
    if (e is DioException) {
      final data = e.response?.data;
      if (data is Map && data['errors'] is Map) {
        final errors = data['errors'] as Map;
        if (errors.isNotEmpty) {
          final first = errors.values.first;
          final msg = first is List && first.isNotEmpty
              ? first.first.toString()
              : first.toString();
          return RemoteExceptions(
            ErrorCode.UNPROCESSABLE_ENTITY,
            msg,
            response: e.response,
          );
        }
      }
    }
    return ErrorHandler.handle(e);
  }
}
