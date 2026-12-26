import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

import '../secure_storage/secure_storage_interface.dart';

class AuthInterceptor extends Interceptor {
  AuthInterceptor(
      this._tokenStorage, {
        this.onUnauthorized,
        this.isSessionClosing,
      });

  final TokenStorage _tokenStorage;

  final void Function()? onUnauthorized;

  final bool Function()? isSessionClosing;

  bool _expiring = false;

  @override
  Future<void> onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) async {
    final requiresToken = options.extra['requiresToken'] == true;

    if (!requiresToken) {
      handler.next(options);
      return;
    }
    final token = await _tokenStorage.getAccessToken();
    debugPrint("Token :   "+ token.toString());

    if (token == null || token.isEmpty) {
      handler.reject(
        DioException(
          requestOptions: options,
          type: DioExceptionType.cancel,
          error: 'no auth token',
        ),
      );

      return;
    }

    final isLogout = options.extra['isLogout'] == true;
    if (!isLogout && (isSessionClosing?.call() ?? false)) {
      handler.reject(
        DioException(
          requestOptions: options,
          type: DioExceptionType.cancel,
          error: 'session is closing',
        ),
      );
      return;
    }

    options.headers['Authorization'] = 'Bearer $token';
    handler.next(options);
  }

  @override
  Future<void> onError(
      DioException err,
      ErrorInterceptorHandler handler,
      ) async {
    final extra = err.requestOptions.extra;
    final requiresToken = extra['requiresToken'] == true;
    final isLogout = extra['isLogout'] == true;
    final isUnauthorized = err.response?.statusCode == 401;

    if (requiresToken && !isLogout && isUnauthorized && !_expiring) {
      _expiring = true;
      try {
        if (await _tokenStorage.hasAccessToken()) {
          await _tokenStorage.clearAccessToken();
          onUnauthorized?.call();
        }
      } finally {
        _expiring = false;
      }
    }

    handler.next(err);
  }
}