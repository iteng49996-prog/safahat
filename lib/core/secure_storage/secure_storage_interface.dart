abstract class TokenStorage {
  Future<String?> getAccessToken();

  Future<void> saveAccessToken(String token);

  Future<void> clearAccessToken();

  Future<bool> hasAccessToken();
}