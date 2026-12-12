import 'package:dio/dio.dart';
import 'package:safahat/core/network/api_constants.dart';
import 'package:safahat/core/secure_storage/secure_storage_interface.dart';
import 'package:safahat/core/network/auth_interceptor.dart';

class ApiClient {
  final Dio dio;

  ApiClient(TokenStorage tokenStorage, {void Function()? onUnauthorized})
      : dio = Dio(BaseOptions(
    baseUrl: ApiConstants.baseUrl,
    headers: {'Accept': 'application/json'},
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 15),
  )) {
    dio.interceptors.add(
      AuthInterceptor(tokenStorage, onUnauthorized: onUnauthorized),
    );
  }
}