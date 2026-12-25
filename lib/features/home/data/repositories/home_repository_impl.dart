import 'package:safahat/core/services/api/home_api_service.dart';
import 'package:safahat/features/auth/domain/entities/user.dart';
import 'package:safahat/features/home/domain/entities/book.dart';
import 'package:safahat/features/home/domain/entities/book_category.dart';
import 'package:safahat/features/home/domain/repositories/home_repository.dart';

import '../datasource/home_local_data_source.dart';

class HomeRepositoryImpl implements HomeRepository {
  HomeRepositoryImpl(this._remote, this._local);

  final HomeApiService _remote;
  final HomeLocalDataSource _local;

  @override
  Future<User> getMe() async {
    try {
      final user = await _remote.getMe();
      await _local.saveUser(user);
      return user;
    } catch (_) {
      final cached = await _local.getUser();
      if (cached != null) return cached;
      rethrow;
    }
  }

  @override
  Future<List<Book>> getBooks() async {
    try {
      final books = await _remote.getBooks();
      await _local.saveBooks(books);
      return books;
    } catch (_) {
      final cached = await _local.getBooks();
      if (cached != null) return cached;
      rethrow; // ما في نت وما في كاش
    }
  }

  @override
  Future<List<BookCategory>> getCategories() async {
    try {
      final categories = await _remote.getCategories();
      await _local.saveCategories(categories);
      return categories;
    } catch (_) {
      final cached = await _local.getCategories();
      if (cached != null) return cached;
      rethrow;
    }
  }
}
