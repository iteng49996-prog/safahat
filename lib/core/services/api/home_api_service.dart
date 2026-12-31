import 'package:dio/dio.dart';
import 'package:safahat/core/errors/error_handler.dart';
import 'package:safahat/features/auth/data/datasources/auth_endpoints.dart';
import 'package:safahat/features/auth/domain/entities/user.dart';
import 'package:safahat/features/auth/data/model/user_model.dart';
import 'package:safahat/features/home/data/model/book_model.dart';
import 'package:safahat/features/home/data/model/category_model.dart';
import 'package:safahat/features/home/domain/entities/book.dart';
import 'package:safahat/features/home/domain/entities/book_category.dart';

class HomeApiService {
  HomeApiService(this._dio);

  final Dio _dio;

  static final Options _auth = Options(extra: {'requiresToken': true});

  Future<User> getMe() async {
    try {
      final res = await _dio.get(AuthEndpoints.profile, options: _auth);
      final data = res.data as Map<String, dynamic>;
      // بيشتغل سواء الرد مغلّف بـ user أو data أو بدون تغليف
      final json = data['user'] ?? data['data'] ?? data;
      return UserModel.fromJson(json as Map<String, dynamic>);
    } catch (e) {
      throw ErrorHandler.handle(e);
    }
  }

  Future<List<BookCategory>> getCategories() async {
    try {
      final res = await _dio.get('/categories', options: _auth);
      return (res.data as List)
          .map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ErrorHandler.handle(e);
    }
  }

  Future<List<Book>> getBooks() async {
    try {
      final res = await _dio.get('/books', options: _auth);
      return (res.data as List)
          .map((e) => BookModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ErrorHandler.handle(e);
    }
  }
}
