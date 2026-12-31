import 'package:safahat/features/auth/domain/entities/user.dart';

abstract class AuthRepository {
  Future<User?> login({required String phone, required String password});

  Future<User?> register({
    required String name,
    required String phone,
    required String password,
    required String passwordConfirmation,
  });

  Future<User?> verifyOtp({required String phone, required String code});

  Future<void> resendOtp(String phone);

  Future<void> logout();
}
