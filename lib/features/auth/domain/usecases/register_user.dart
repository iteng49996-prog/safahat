import 'package:safahat/features/auth/domain/entities/user.dart';

import '../repository/auth_repository.dart';

class RegisterUser {
  RegisterUser(this._repository);

  final AuthRepository _repository;

  Future<User?> call({
    required String name,
    required String phone,
    required String password,
    required String passwordConfirmation,
  }) =>
      _repository.register(
        name: name,
        phone: phone,
        password: password,
        passwordConfirmation: passwordConfirmation,
      );
}
