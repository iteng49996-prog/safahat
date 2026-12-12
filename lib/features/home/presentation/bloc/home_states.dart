import 'package:equatable/equatable.dart';
import 'package:safahat/core/state/state_value.dart';
import 'package:safahat/features/auth/domain/entities/user.dart';
import 'package:safahat/features/home/domain/entities/book.dart';
import 'package:safahat/features/home/domain/entities/book_category.dart';

import '../utils/search_normalizer.dart';
export 'package:safahat/core/state/state_value.dart';

class HomeState extends Equatable {
  const HomeState({
    this.userState = StateValue.init,
    this.user,
    this.categoriesState = StateValue.init,
    this.categories = const [],
    this.booksState = StateValue.init,
    this.booksMessage = '',
    this.books = const [],
    this.selectedCategoryId,
    this.searchQuery = '',
  });

  final StateValue userState;
  final User? user;

  final StateValue categoriesState;
  final List<BookCategory> categories;

  final StateValue booksState;
  final String booksMessage;
  final List<Book> books;

  final int? selectedCategoryId;
  final String searchQuery;

  List<Book> get visibleBooks {
    final q = normalizeSearch(searchQuery);
    return books.where((b) {
      if (selectedCategoryId != null && b.categoryId != selectedCategoryId) {
        return false;
      }
      if (q.isEmpty) return true;
      return normalizeSearch(b.title).contains(q) ||
          normalizeSearch(b.author).contains(q) ||
          normalizeSearch(b.categoryName ?? '').contains(q);
    }).toList();
  }

  HomeState copyWith({
    StateValue? userState,
    User? user,
    StateValue? categoriesState,
    List<BookCategory>? categories,
    StateValue? booksState,
    String? booksMessage,
    List<Book>? books,
    int? selectedCategoryId,
    bool clearCategory = false,
    String? searchQuery,
  }) {
    return HomeState(
      userState: userState ?? this.userState,
      user: user ?? this.user,
      categoriesState: categoriesState ?? this.categoriesState,
      categories: categories ?? this.categories,
      booksState: booksState ?? this.booksState,
      booksMessage: booksMessage ?? this.booksMessage,
      books: books ?? this.books,
      selectedCategoryId:
          clearCategory ? null : (selectedCategoryId ?? this.selectedCategoryId),
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [
        userState,
        user,
        categoriesState,
        categories,
        booksState,
        booksMessage,
        books,
        selectedCategoryId,
        searchQuery,
      ];
}
