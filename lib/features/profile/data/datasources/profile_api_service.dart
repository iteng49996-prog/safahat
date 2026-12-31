import 'package:dio/dio.dart';
import 'package:safahat/core/errors/error_handler.dart';
import 'package:safahat/features/auth/data/datasources/auth_endpoints.dart';

class ProfileApiService {
  ProfileApiService(this._dio);

  final Dio _dio;

  Future<void> update({
    String? name,
    String? avatarPath,
    bool removeAvatar = false,
  }) async {
    try {
      final form = FormData.fromMap({
        if (name != null) 'name': name,
        if (avatarPath != null)
          'avatar': await MultipartFile.fromFile(avatarPath),
        if (removeAvatar) 'remove_avatar': '1',
      });
      await _dio.post(
        AuthEndpoints.profile,
        data: form,
        options: Options(extra: {'requiresToken': true}),
      );
    } catch (e) {
      throw ErrorHandler.handle(e);
    }
  }
}
