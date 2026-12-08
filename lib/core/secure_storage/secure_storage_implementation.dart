import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:safahat/core/secure_storage/secure_storage_interface.dart';

class SecureTokenStorage implements TokenStorage {
  SecureTokenStorage(this._storage);

  final FlutterSecureStorage _storage;
  static const String _accessTokenKey = 'token';

  @override
  Future<void> clearAccessToken() {
    return _storage.delete(key: _accessTokenKey);
  }

  @override
  Future<String?> getAccessToken() {
    return _storage.read(key: _accessTokenKey);
  }

  @override
  Future<void> saveAccessToken(String token) {
    return _storage.write(key: _accessTokenKey, value: token);
  }

  @override
  Future<bool> hasAccessToken() async {
    final token = await getAccessToken();
    return token != null && token.isNotEmpty;
  }
}