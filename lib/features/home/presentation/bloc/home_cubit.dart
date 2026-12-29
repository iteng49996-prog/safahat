import 'package:bloc/bloc.dart';
import 'package:safahat/core/errors/error_code.dart';
import 'package:safahat/core/errors/remote_excpetions.dart';
import '../../domain/usecases/get_books.dart';
import '../../domain/usecases/get_categories.dart';
import '../../domain/usecases/get_me.dart';
import 'home_states.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({
    required GetMe getMe,
    required GetBooks getBooks,
    required GetCategories getCategories,
  })  : _getMe = getMe,
        _getBooks = getBooks,
        _getCategories = getCategories,
        super(const HomeState());

  final GetMe _getMe;
  final GetBooks _getBooks;
  final GetCategories _getCategories;

  String _msg(Object e) => e is RemoteExceptions
      ? e.errorMsg
      : ErrorCode.APP_ERROR.getLocalizedMessage();

  Future<void> load() async {
    await Future.wait([loadUser(), loadCategories(), loadBooks()]);
  }

  Future<void> loadUser() async {
    emit(state.copyWith(userState: StateValue.loading));
    try {
      final user = await _getMe();
      if (isClosed) return;
      emit(state.copyWith(userState: StateValue.loaded, user: user));
    } catch (_) {
      if (isClosed) return;
      emit(state.copyWith(userState: StateValue.error));
    }
  }

  Future<void> loadCategories() async {
    emit(state.copyWith(categoriesState: StateValue.loading));
    try {
      final categories = await _getCategories();
      if (isClosed) return;
      emit(state.copyWith(
        categoriesState: StateValue.loaded,
        categories: categories,
      ));
    } catch (_) {
      if (isClosed) return;
      emit(state.copyWith(categoriesState: StateValue.error));
    }
  }

  Future<void> loadBooks() async {
    if (state.books.isEmpty) {
      emit(state.copyWith(booksState: StateValue.loading));
    }
    try {
      final books = await _getBooks();
      if (isClosed) return;
      emit(state.copyWith(booksState: StateValue.loaded, books: books));
    } catch (e) {
      if (isClosed) return;
      emit(state.copyWith(
        booksState: StateValue.error,
        booksMessage: _msg(e),
      ));
    }
  }

  void selectCategory(int? id) {
    emit(state.copyWith(selectedCategoryId: id, clearCategory: id == null));
  }

  void search(String query) {
    emit(state.copyWith(searchQuery: query));
  }
}
