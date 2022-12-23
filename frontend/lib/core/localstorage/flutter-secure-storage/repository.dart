import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:frontend/core/localstorage/datasource.dart';

class SecureStorage implements LocalStorage {
  late final FlutterSecureStorage storage;
  final String _token = "token";

  SecureStorage() {
    storage = const FlutterSecureStorage();
  }

  @override
  Future<void> deleteToken() async {
    await storage.delete(key: _token);
  }

  @override
  Future<String> getToken() async {
    final value = await storage.read(key: _token);
    return value ?? "";
  }

  @override
  Future<bool> isTokenSored() async {
    final value = await storage.read(key: _token);
    return value != null;
  }

  @override
  Future<void> storeToke(String? token) async {
    if (token == null) {
      throw Exception("Invalid token");
    } else {
      await storage.write(key: _token, value: token);
    }
  }
}
