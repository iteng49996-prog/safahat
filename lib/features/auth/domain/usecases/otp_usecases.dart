import 'package:safahat/features/auth/domain/entities/user.dart';
import 'package:safahat/features/auth/domain/repository/auth_repository.dart';

class VerifyOtp {
  VerifyOtp(this._repository);
  final AuthRepository _repository;
  Future<User?> call({required String phone, required String code}) =>
      _repository.verifyOtp(phone: phone, code: code);
}

class ResendOtp {
  ResendOtp(this._repository);
  final AuthRepository _repository;
  Future<void> call(String phone) => _repository.resendOtp(phone);
}
