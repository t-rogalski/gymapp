import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../features/auth/presentation/providers/auth_provider.dart';
import 'token_storage.dart';

part 'api_client.g.dart';

class ApiConfig {
  // Emulator Androida -> 10.0.2.2, iOS simulator -> localhost,
  // fizyczny telefon -> IP komputera w LAN (+ runserver 0.0.0.0:8000)
  static const baseUrl = String.fromEnvironment(
    'API_URL',
    defaultValue: 'http://10.0.2.2:8000',
  );
}

class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required this.dio,
    required this.storage,
    required this.onSessionExpired,
  });

  final Dio dio;
  final TokenStorage storage;
  final void Function() onSessionExpired;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (options.extra['noAuth'] != true) {
      final token = await storage.accessToken;
      if (token != null) options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final req = err.requestOptions;
    final canRetry =
        err.response?.statusCode == 401 &&
        req.extra['noAuth'] != true &&
        req.extra['retried'] != true;
    final refresh = await storage.refreshToken;
    if (!canRetry || refresh == null) return handler.next(err);

    String newAccess;
    try {
      final res = await Dio(
        BaseOptions(baseUrl: dio.options.baseUrl),
      ).post('/api/auth/token/refresh/', data: {'refresh': refresh});
      newAccess = res.data['access'] as String;
      await storage.saveTokens(
        access: newAccess,
        refresh: res.data['refresh'] as String?, // gdy włączona rotacja
      );
    } catch (_) {
      await storage.clear();
      onSessionExpired();
      return handler.next(err);
    }

    try {
      req.headers['Authorization'] = 'Bearer $newAccess';
      req.extra['retried'] = true;
      handler.resolve(await dio.fetch(req));
    } on DioException catch (e) {
      handler.next(e);
    }
  }
}

@Riverpod(keepAlive: true)
TokenStorage tokenStorage(TokenStorageRef ref) => TokenStorage();

@Riverpod(keepAlive: true)
Dio dio(DioRef ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: ApiConfig.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {'Content-Type': 'application/json'},
    ),
  );
  dio.interceptors.add(
    AuthInterceptor(
      dio: dio,
      storage: ref.watch(tokenStorageProvider),
      onSessionExpired: () =>
          ref.read(authNotifierProvider.notifier).sessionExpired(),
    ),
  );
  return dio;
}
