import 'package:bloc/bloc.dart';
import 'package:safahat/features/home/domain/entities/book.dart';
import '../../data/datasources/local_favorites_datasource.dart';
import 'favorites_states.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit({required FavoritesLocalDataSource local})
      : _local = local,
        super(const FavoritesState()) {
    _load();
  }

  final FavoritesLocalDataSource _local;

  Future<void> _load() async {
    final saved = await _local.getFavorites();
    if (isClosed || saved.isEmpty) return;
    final currentIds = state.books.map((b) => b.id).toSet();
    final merged = [
      ...saved.where((b) => !currentIds.contains(b.id)),
      ...state.books,
    ];
    emit(state.copyWith(books: merged));
  }

  bool isFavorite(int bookId) => state.books.any((b) => b.id == bookId);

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

  void _save() => _local.saveFavorites(state.books);

  Future<void> clear() async {
    emit(const FavoritesState());
    await _local.clear();
  }
}
