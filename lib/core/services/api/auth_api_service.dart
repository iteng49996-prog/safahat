import 'package:safahat/core/localization/tr.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:fluttertoast/fluttertoast.dart';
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
      await _saveSession(auth);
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
      _showDebugCode(res.data);
      final auth = AuthResponseModel.fromJson(res.data);
      await _saveSession(auth);
      return auth;
    } catch (e) {
      throw ErrorHandler.handle(e);
    }
  }

  Future<AuthResponseModel> verifyOtp({
    required String phone,
    required String code,
  }) async {
    try {
      final res = await _dio.post(
        AuthEndpoints.verifyOtp,
        data: {'phone': phone, 'code': code},
      );
      final auth = AuthResponseModel.fromJson(res.data);
      await _saveSession(auth);
      return auth;
    } catch (e) {
      throw ErrorHandler.handle(e);
    }
  }

  Future<void> resendOtp(String phone) async {
    try {
      final res =
      await _dio.post(AuthEndpoints.resendOtp, data: {'phone': phone});
      debugPrint('OTP: ${res.data}');
      _showDebugCode(res.data);
    } catch (e) {
      throw ErrorHandler.handle(e);
    }
  }

  Future<void> _saveSession(AuthResponseModel auth) async {
    final token = auth.token;
    if (token == null) return;
    await _local.clearUser();
    await _tokenStorage.saveAccessToken(token);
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

  void _showDebugCode(dynamic data) {
    if (!kDebugMode) return;
    final code = data is Map ? data['debug_code'] : null;
    if (code != null) {
      Fluttertoast.showToast(msg: tr.verificationCode('$code'));
    }
  }

}