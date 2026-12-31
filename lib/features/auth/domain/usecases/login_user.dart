import 'package:safahat/features/auth/domain/entities/user.dart';

import '../repository/auth_repository.dart';

class LoginUser {
  LoginUser(this._repository);

  final AuthRepository _repository;

  Future<User?> call({required String phone, required String password}) =>
      _repository.login(phone: phone, password: password);
}
