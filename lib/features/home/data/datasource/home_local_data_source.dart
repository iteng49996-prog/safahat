import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:safahat/features/auth/data/model/user_model.dart';
import 'package:safahat/features/auth/domain/entities/user.dart';
import 'package:safahat/features/home/data/model/book_model.dart';
import 'package:safahat/features/home/data/model/category_model.dart';
import 'package:safahat/features/home/domain/entities/book.dart';
import 'package:safahat/features/home/domain/entities/book_category.dart';

/// الكاش المحلي: آخر نسخة من المستخدم والكتب والتصنيفات.
class HomeLocalDataSource {
  static const _userKey = 'cached_user';
  static const _booksKey = 'cached_books';
  static const _categoriesKey = 'cached_categories';

  Future<void> saveUser(User user) => _save(_userKey, [
        {'id': user.id, 'name': user.name, 'phone': user.phone, 'role': user.role},
      ]);

  Future<User?> getUser() async {
    final list = await _read(_userKey);
    return list == null ? null : UserModel.fromJson(list.first);
  }

  /// عند تسجيل الخروج أو الدخول، حتى ما يشوف حساب بيانات حساب تاني.
  Future<void> clearUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
  }

  Future<void> saveBooks(List<Book> books) => _save(_booksKey, [
        for (final b in books)
          {
            // نفس شكل JSON السيرفر، حتى نقرأه بـ fromJson.
            'id': b.id,
            'category_id': b.categoryId,
            'category': {'name': b.categoryName},
            'title': b.title,
            'author': b.author,
            'description': b.description,
            'price': b.price,
            'quantity': b.quantity,
          },
      ]);

  Future<void> saveCategories(List<BookCategory> categories) =>
      _save(_categoriesKey, [
        for (final c in categories) {'id': c.id, 'name': c.name},
      ]);

  /// بترجع null إذا ما في نسخة محفوظة.
  Future<List<Book>?> getBooks() async {
    final list = await _read(_booksKey);
    return list?.map<Book>(BookModel.fromJson).toList();
  }

  Future<List<BookCategory>?> getCategories() async {
    final list = await _read(_categoriesKey);
    return list?.map<BookCategory>(CategoryModel.fromJson).toList();
  }

  Future<void> _save(String key, List<Map<String, dynamic>> data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, jsonEncode(data));
  }

  Future<List<Map<String, dynamic>>?> _read(String key) async {
    final prefs = await SharedPreferences.getInstance();
    final text = prefs.getString(key);
    if (text == null) return null;
    return (jsonDecode(text) as List).cast<Map<String, dynamic>>();
  }
}
