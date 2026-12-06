import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenStorage {
  static const _access = 'access_token';
  static const _refresh = 'refresh_token';
  static const _user = 'user_json';
  final _s = const FlutterSecureStorage();

  Future<String?> get accessToken => _s.read(key: _access);
  Future<String?> get refreshToken => _s.read(key: _refresh);

  Future<void> saveTokens({required String access, String? refresh}) async {
    await _s.write(key: _access, value: access);
    if (refresh != null) await _s.write(key: _refresh, value: refresh);
  }

  Future<void> saveUser(Map<String, dynamic> json) =>
      _s.write(key: _user, value: jsonEncode(json));

  Future<Map<String, dynamic>?> readUser() async {
    final raw = await _s.read(key: _user);
    return raw == null ? null : jsonDecode(raw) as Map<String, dynamic>;
  }

  Future<void> clear() => _s.deleteAll();
}
