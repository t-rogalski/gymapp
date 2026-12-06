import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/token_storage.dart';
import '../domain/user_model.dart';

part 'auth_repository.g.dart';

class AuthRepository {
  AuthRepository(this._dio, this._storage);
  final Dio _dio;
  final TokenStorage _storage;

  Options get _noAuth => Options(extra: {'noAuth': true});

  Future<UserModel> login({
    required String username,
    required String password,
  }) async {
    try {
      final res = await _dio.post<Map<String, dynamic>>(
        '/api/auth/login/',
        data: {'username': username, 'password': password},
        options: _noAuth,
      );
      final data = res.data!;
      return _persist(
        user: data['user'] as Map<String, dynamic>,
        access: data['access'] as String,
        refresh: data['refresh'] as String,
      );
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw ApiException(
          'Nieprawidłowa nazwa użytkownika lub hasło',
          statusCode: 401,
        );
      }
      throw ApiException.fromDio(e);
    }
  }

  Future<UserModel> register({
    required String username,
    required String password,
    required int birthYear,
    required int heightCm,
    required double weightKg,
    required String experienceLevel,
    required String goal,
    required List<String> availableEquipment,
  }) async {
    try {
      final res = await _dio.post<Map<String, dynamic>>(
        '/api/auth/register/',
        data: {
          'username': username,
          'password': password,
          'birth_year': birthYear,
          'height_cm': heightCm,
          'weight_kg': weightKg.toStringAsFixed(2),
          'experience_level': experienceLevel,
          'goal': goal,
          'available_equipment': availableEquipment,
          'injuries': <String>[],
        },
        options: _noAuth,
      );
      final data = res.data!;
      final tokens = data['tokens'] as Map<String, dynamic>;
      return _persist(
        user: data['user'] as Map<String, dynamic>,
        access: tokens['access'] as String,
        refresh: tokens['refresh'] as String,
      );
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<UserModel> updateProfile({
    required int birthYear,
    required int heightCm,
    required double weightKg,
    required String experienceLevel,
    required String goal,
    required List<String> availableEquipment,
  }) async {
    try {
      final response = await _dio.patch<Map<String, dynamic>>(
        '/api/auth/profile/',
        data: {
          'birth_year': birthYear,
          'height_cm': heightCm,
          'weight_kg': weightKg.toStringAsFixed(2),
          'experience_level': experienceLevel,
          'goal': goal,
          'available_equipment': availableEquipment,
        },
      );
      final user = response.data!;
      await _storage.saveUser(user);
      return UserModel.fromJson(user);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// Wywoływane przy starcie aplikacji.
  Future<UserModel?> restoreSession() async {
    try {
      if (await _storage.accessToken == null) return null;
      final json = await _storage.readUser();
      return json == null ? null : UserModel.fromJson(json);
    } catch (_) {
      await _storage.clear();
      return null;
    }
  }

  Future<void> logout() async {
    try {
      final refresh = await _storage.refreshToken;
      if (refresh != null) {
        await _dio.post('/api/auth/logout/', data: {'refresh': refresh});
      }
    } catch (_) {
      // nawet jeśli serwer nie odpowie, wylogowujemy lokalnie
    } finally {
      await _storage.clear();
    }
  }

  Future<UserModel> _persist({
    required Map<String, dynamic> user,
    required String access,
    required String refresh,
  }) async {
    await _storage.saveTokens(access: access, refresh: refresh);
    await _storage.saveUser(user);
    return UserModel.fromJson(user);
  }
}

@Riverpod(keepAlive: true)
AuthRepository authRepository(AuthRepositoryRef ref) =>
    AuthRepository(ref.watch(dioProvider), ref.watch(tokenStorageProvider));
