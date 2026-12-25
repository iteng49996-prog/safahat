import 'package:dio/dio.dart';
import 'package:safahat/core/errors/error_handler.dart'; 
import 'package:safahat/core/secure_storage/secure_storage_interface.dart';
import 'package:safahat/features/auth/data/datasources/auth_endpoints.dart';
import '../../../features/auth/data/model/auth_response_model.dart';
import '../../../features/home/data/datasource/home_local_data_source.dart';
import '../../errors/error_code.dart';

class AuthApiService {
  AuthApiService(this._dio, this._tokenStorage, this._local);

  final Dio _dio;
  final TokenStorage _tokenStorage;
  final HomeLocalDataSource _local;

  Future<AuthResponseModel> login({
    required String phone,
    required String password,
  }) async {
    try {
      final res = await _dio.post(
        AuthEndpoints.login,
        data: {'phone': phone, 'password': password},
      );
      final auth = AuthResponseModel.fromJson(res.data);
      await _local.clearUser();
      await _tokenStorage.saveAccessToken(auth.token);
      return auth;
    } catch (e) {
      throw ErrorHandler.handle(e);
    }
  }

  Future<AuthResponseModel> register({
    required String name,
    required String phone,
    required String password,
    required String passwordConfirmation,
  }) async {
    try {
      final res = await _dio.post(
        AuthEndpoints.register,
        data: {
          'name': name,
          'phone': phone,
          'password': password,
          'password_confirmation': passwordConfirmation,
        },
      );
      final auth = AuthResponseModel.fromJson(res.data);
      await _local.clearUser();
      await _tokenStorage.saveAccessToken(auth.token);
      return auth;
    } catch (e) {
      throw ErrorHandler.handle(e);
    }
  }

  Future<void> logout() async {
    try {
      await _dio.post(
        AuthEndpoints.logout,
        options: Options(extra: {'requiresToken': true, 'isLogout': true}),
      );
      await _tokenStorage.clearAccessToken();
      await _local.clearUser();
    } catch (e) {
      final error = ErrorHandler.handle(e);
      if (error.errorCode == ErrorCode.UNAUTHENTICATED) {
        await _tokenStorage.clearAccessToken();
        await _local.clearUser();
        return;
      }
      throw error;
    }
  }
}