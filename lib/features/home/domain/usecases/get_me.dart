import 'package:safahat/features/auth/domain/entities/user.dart';
import 'package:safahat/features/home/domain/repositories/home_repository.dart';

class GetMe {
  GetMe(this._repository);

  final HomeRepository _repository;

  Future<User> call() => _repository.getMe();
}
