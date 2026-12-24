import 'dart:convert';

import 'package:safahat/features/home/domain/entities/book.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// حفظ المفضلة محلياً على الجهاز، عشان تضل بعد ما يسكر التطبيق.
class FavoritesStorage {
  static const _key = 'favorite_books';

  static Future<List<Book>> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_key);
      if (raw == null || raw.isEmpty) return [];
      final list = jsonDecode(raw) as List;
      return list
          .map((e) => _fromMap(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  static Future<void> save(List<Book> books) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _key,
      jsonEncode(books.map(_toMap).toList()),
    );
  }

  static Map<String, dynamic> _toMap(Book b) => {
        'id': b.id,
        'category_id': b.categoryId,
        'category_name': b.categoryName,
        'title': b.title,
        'author': b.author,
        'description': b.description,
        'price': b.price,
        'quantity': b.quantity,
        'cover_url': b.coverUrl,
      };

  static Book _fromMap(Map<String, dynamic> m) => Book(
        id: m['id'] as int,
        categoryId: m['category_id'] as int,
        categoryName: m['category_name'] as String?,
        title: m['title'] as String,
        author: m['author'] as String? ?? '',
        description: m['description'] as String? ?? '',
        price: m['price'] as num,
        quantity: m['quantity'] as int,
        coverUrl: m['cover_url'] as String?,
      );
}
