// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:frontend/core/util/constants/urls.dart';
import 'package:http/http.dart' as http;

import 'package:frontend/features/notes/data/datasources/remote_data_source.dart';
import 'package:frontend/features/notes/data/models/note.dart';

import '../../../../../core/localstorage/datasource.dart';

class HttpNoteDataSource implements NoteRemoteDataSource {
  final http.Client client;
  final LocalStorage localStorage;
  Future<Map<String, String>> get _headerToken async =>
      {"token": await localStorage.getToken()};

  HttpNoteDataSource({
    required this.client,
    required this.localStorage,
  });
  @override
  Future<void> addNote(String body) async {
    final response = await client.post(
      Uri.parse(noteUrl),
      headers: await _headerToken,
      body: json.encode({"body": body}),
    );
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
  Future<void> deleteNote(String id) async {
    final response = await client.delete(
      Uri.parse("$deleteNoteUrl/$id"),
      headers: await _headerToken,
    );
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
  Future<Notes> listNotes() async {
    final response = await client.get(
      Uri.parse(noteUrl),
      headers: await _headerToken,
    );
    if (response.statusCode == 200) {
      final token = response.headers["token"];
      if (token == null) {
        throw Exception("Server Error");
      } else {
        await localStorage.storeToke(token);
        return Notes.fromMap(json.decode(response.body));
      }
    } else if (response.statusCode == 401) {
      throw Exception("unauthorized");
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
  Future<void> signOut() async {
    final token = await localStorage.getToken();
    if (token == "") {
      throw Exception("Not logged in");
    } else {
      await localStorage.deleteToken();
    }
  }
}

String? getErrorMessage(Map<String, dynamic> json) {
  return json["error"];
}
