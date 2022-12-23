abstract class LocalStorage {
  Future<void> storeToke(String? token);
  Future<bool> isTokenSored();
  Future<String> getToken();
  Future<void> deleteToken();
}
