import 'package:safahat/features/home/domain/entities/book.dart';
import 'package:safahat/features/home/domain/repositories/home_repository.dart';

class GetBooks {
  GetBooks(this._repository);

  final HomeRepository _repository;

  Future<List<Book>> call() => _repository.getBooks();
}
