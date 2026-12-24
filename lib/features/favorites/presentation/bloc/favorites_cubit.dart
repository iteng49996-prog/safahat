import 'package:bloc/bloc.dart';
import 'package:safahat/features/home/domain/entities/book.dart';
import 'favorites_states.dart';
import 'favorites_storage.dart';

/// إدارة المفضلة. محفوظة محلياً على الجهاز (الباك ما عنده endpoint للمفضلة).
class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit() : super(const FavoritesState()) {
    _load();
  }

  /// يحمّل المفضلة المحفوظة عند فتح التطبيق
  Future<void> _load() async {
    final saved = await FavoritesStorage.load();
    if (isClosed || saved.isEmpty) return;
    // إذا المستخدم ضاف كتب قبل ما تنحمّل المفضلة، ما نمسحها
    final currentIds = state.books.map((b) => b.id).toSet();
    final merged = [
      ...saved.where((b) => !currentIds.contains(b.id)),
      ...state.books,
    ];
    emit(state.copyWith(books: merged));
  }

  bool isFavorite(int bookId) => state.books.any((b) => b.id == bookId);

  /// يضيف الكتاب إذا مو موجود، ويشيله إذا موجود
  void toggle(Book book) {
    if (isFavorite(book.id)) {
      remove(book.id);
    } else {
      emit(state.copyWith(books: [...state.books, book]));
      _save();
    }
  }

  void remove(int bookId) {
    emit(state.copyWith(
      books: state.books.where((b) => b.id != bookId).toList(),
    ));
    _save();
  }

  void search(String query) => emit(state.copyWith(searchQuery: query));

  void _save() => FavoritesStorage.save(state.books);
}
