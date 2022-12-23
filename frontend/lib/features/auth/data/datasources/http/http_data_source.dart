import 'dart:convert';

import 'package:frontend/core/localstorage/datasource.dart';
import 'package:frontend/core/util/constants/urls.dart';
import 'package:frontend/features/auth/data/datasources/remote_data_source.dart';
import 'package:http/http.dart' as http;

class HttpAuthRemoteDataSource implements AuthRemoteDataSource {
  final http.Client client;
  final LocalStorage localStorage;
  Future<Map<String, String>> get _headerToken async =>
      {"token": await localStorage.getToken()};

  HttpAuthRemoteDataSource({
    required this.client,
    required this.localStorage,
  });

  @override
  Future<bool> isLoggedIn() async {
    final isTokenStored = await localStorage.isTokenSored();
    if (isTokenStored) {
      var response = await client.get(
        Uri.parse(validateAuthUrl),
        headers: await _headerToken,
      );
      if (response.statusCode == 200) {
        return true;
      } else {
        return false;
      }
    } else {
      return false;
    }
  }

  @override
  Future<void> signIn(String email, String password) async {
    var response = await client.post(Uri.parse(signInUrl),
        body: json.encode({
          "password": password,
          "email": email,
        }));
    if (response.statusCode == 200) {
      final token = response.headers["token"];
      if (token == null) {
        throw Exception("Server Error");
      } else {
        await localStorage.storeToke(token);
      }
    } else {
      final message = getErrorMessage(json.decode(response.body));
      if (message != null) {
        throw Exception(message);
      } else {
        throw Exception("Server Error");
      }
    }
  }

  @override
  Future<void> signUp(String email, String password, String username) async {
    var response = await client.post(Uri.parse(signUpUrl),
        body: json.encode({
          "email": email,
          "password": password,
          "username": username,
        }));
    if (response.statusCode == 200) {
      final token = response.headers["token"];
      if (token == null) {
        throw Exception("Server Error");
      } else {
        await localStorage.storeToke(token);
      }
    } else {
      final message = getErrorMessage(json.decode(response.body));
      if (message != null) {
        throw Exception(message);
      } else {
        throw Exception("Server Error");
      }
    }
  }
}

String? getErrorMessage(Map<String, dynamic> json) {
  return json["error"];
}
