import 'package:equatable/equatable.dart';
import 'package:safahat/features/home/domain/entities/book.dart';

class FavoritesState extends Equatable {
  const FavoritesState({
    this.books = const [],
    this.searchQuery = '',
  });

  /// الكتب المفضلة (بالترتيب اللي انضافت فيه)
  final List<Book> books;
  final String searchQuery;

  /// الكتب بعد البحث بالعنوان أو المؤلف
  List<Book> get visibleBooks {
    final q = searchQuery.trim().toLowerCase();
    if (q.isEmpty) return books;
    return books
        .where((b) =>
            b.title.toLowerCase().contains(q) ||
            b.author.toLowerCase().contains(q))
        .toList();
  }

  FavoritesState copyWith({List<Book>? books, String? searchQuery}) {
    return FavoritesState(
      books: books ?? this.books,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [books, searchQuery];
}
