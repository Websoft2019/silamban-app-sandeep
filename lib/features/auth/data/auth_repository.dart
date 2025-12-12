import 'dart:convert';

import 'package:scoring_game/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:scoring_game/features/auth/data/models/user_model.dart';
import 'package:scoring_game/features/auth/domain/entities/user.dart';
import 'package:scoring_game/features/auth/domain/repositories/auth_repository.dart';
import 'package:scoring_game/helpers/api_request.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepositoryImpl implements AuthRepository {
  static const _userCacheKey = "AUTH_USER";
  static const _tokenCacheKey = "AUTH_TOKEN";

  final AuthRemoteDataSource _remote;

  AuthRepositoryImpl(this._remote);

  @override
  Future<User> login(String email, String password) async {
    final response = await _remote.login(email: email, password: password);
    if (response.statusCode != 200) {
      throw Exception("Login failed (${response.statusCode}).");
    }
    final data = _extractData(response.data);
    final token = _extractToken(data);
    await APIRequest.setAuthToken(token);

    final user = _extractUser(data, fallbackEmail: email);
    await _persistUser(user);
    return user;
  }

  @override
  Future<User?> restoreSession() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(_tokenCacheKey);
    if (token == null || token.isEmpty) return null;
    await APIRequest.setAuthToken(token);

    final cachedUser = prefs.getString(_userCacheKey);
    if (cachedUser == null || cachedUser.isEmpty) return null;
    try {
      final decoded = jsonDecode(cachedUser);
      if (decoded is Map<String, dynamic>) {
        return User.fromJson(decoded);
      }
    } catch (_) {
      // Ignore corrupted cache entries and treat as no session.
    }
    return null;
  }

  @override
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenCacheKey);
    await prefs.remove(_userCacheKey);
    APIRequest.defaultHeaders.remove("Authorization");
  }

  Map<String, dynamic> _extractData(dynamic raw) {
    if (raw is Map<String, dynamic>) {
      final innerData = raw['data'];
      if (innerData is Map<String, dynamic>) {
        return innerData;
      }
      return raw;
    }
    if (raw is Map) {
      final map = raw.map((key, value) => MapEntry(key.toString(), value));
      final innerData = map['data'];
      if (innerData is Map<String, dynamic>) {
        return innerData;
      }
      return map;
    }
    throw Exception("Invalid response format from server.");
  }

  String _extractToken(Map<String, dynamic> data) {
    final token = data['access_token'] ?? data['token'];
    if (token is String && token.isNotEmpty) {
      return token;
    }
    throw Exception("Login succeeded but no access token was returned.");
  }

  User _extractUser(Map<String, dynamic> data,
      {required String fallbackEmail}) {
    final userData = data['user'];
    if (userData is Map<String, dynamic>) {
      return UserModel.fromJson(userData).toDomain();
    }
    final merged = {
      ...data,
      "email": data['email'] ?? fallbackEmail,
      "name": data['name'] ?? fallbackEmail,
    };
    return UserModel.fromJson(
      merged.map((k, v) => MapEntry(k.toString(), v)),
    ).toDomain();
  }

  Future<void> _persistUser(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userCacheKey, jsonEncode(user.toJson()));
  }
}
