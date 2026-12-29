import 'package:safahat/features/home/domain/entities/book_category.dart';
import 'package:safahat/features/home/domain/repositories/home_repository.dart';

class GetCategories {
  GetCategories(this._repository);

  final HomeRepository _repository;

  Future<List<BookCategory>> call() => _repository.getCategories();
}
