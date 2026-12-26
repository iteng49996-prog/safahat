import 'dart:convert';

import 'package:safahat/features/home/domain/entities/book.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritesLocalDataSource {
  static const _favoritesKey = 'favorite_books';

  Future<void> saveFavorites(List<Book> books) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _favoritesKey,
      jsonEncode([
        for (final b in books)
          {
            'id': b.id,
            'category_id': b.categoryId,
            'category_name': b.categoryName,
            'title': b.title,
            'author': b.author,
            'description': b.description,
            'price': b.price,
            'quantity': b.quantity,
            'cover_url': b.coverUrl,
          },
      ]),
    );
  }

  Future<List<Book>> getFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final text = prefs.getString(_favoritesKey);
      if (text == null) return [];
      return (jsonDecode(text) as List)
          .cast<Map<String, dynamic>>()
          .map(_fromMap)
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_favoritesKey);
  }

  Book _fromMap(Map<String, dynamic> m) => Book(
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