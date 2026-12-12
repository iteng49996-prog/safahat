import 'package:bloc/bloc.dart';
import 'package:safahat/core/errors/error_code.dart';
import 'package:safahat/core/errors/remote_excpetions.dart';
import 'package:safahat/core/services/api/home_api_service.dart';
import 'home_states.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({required HomeApiService homeApiService})
      : _api = homeApiService,
        super(const HomeState());

  final HomeApiService _api;

  String _msg(Object e) => e is RemoteExceptions
      ? e.errorMsg
      : ErrorCode.APP_ERROR.getLocalizedMessage();

  /// تحميل كل شي مع بعض. كل جزء بيفشل لحاله بدون ما يأثر على الباقي.
  Future<void> load() async {
    await Future.wait([loadUser(), loadCategories(), loadBooks()]);
  }

  Future<void> loadUser() async {
    emit(state.copyWith(userState: StateValue.loading));
    try {
      final user = await _api.getMe();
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
      final categories = await _api.getCategories();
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
    // ما نعرض تحميل إذا في كتب ظاهرة (مثل السحب للتحديث).
    if (state.books.isEmpty) {
      emit(state.copyWith(booksState: StateValue.loading));
    }
    try {
      final books = await _api.getBooks();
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
