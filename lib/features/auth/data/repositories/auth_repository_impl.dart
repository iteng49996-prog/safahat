import 'package:safahat/core/services/api/auth_api_service.dart';
import 'package:safahat/features/auth/domain/entities/user.dart';

import '../../domain/repository/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._remote);

  final AuthApiService _remote;

  @override
  Future<User?> login({required String phone, required String password}) async {
    final res = await _remote.login(phone: phone, password: password);
    return res.token == null ? null : res.user;
  }

  @override
  Future<User?> register({
    required String name,
    required String phone,
    required String password,
    required String passwordConfirmation,
  }) async {
    final res = await _remote.register(
      name: name,
      phone: phone,
      password: password,
      passwordConfirmation: passwordConfirmation,
    );
    return res.token == null ? null : res.user;
  }

  @override
  Future<User?> verifyOtp({required String phone, required String code}) async {
    final res = await _remote.verifyOtp(phone: phone, code: code);
    return res.token == null ? null : res.user;
  }

  @override
  Future<void> resendOtp(String phone) => _remote.resendOtp(phone);

  @override
  Future<void> logout() => _remote.logout();
}
