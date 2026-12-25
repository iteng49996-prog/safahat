import 'package:safahat/features/auth/domain/entities/user.dart';
import 'package:safahat/features/home/domain/entities/book.dart';
import 'package:safahat/features/home/domain/entities/book_category.dart';

abstract class HomeRepository {
  Future<User> getMe();

  Future<List<Book>> getBooks();

  Future<List<BookCategory>> getCategories();
}
