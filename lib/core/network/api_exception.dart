import 'package:dio/dio.dart';

class ApiException implements Exception {
  ApiException(this.message, {this.statusCode});
  final String message;
  final int? statusCode;

  factory ApiException.fromDio(DioException e) {
    final code = e.response?.statusCode;
    if (code == null) {
      return ApiException('Brak połączenia z serwerem');
    }
    if (code >= 500) {
      return ApiException('Błąd serwera, spróbuj ponownie', statusCode: code);
    }
    return ApiException(
      _firstMessage(e.response?.data) ?? 'Coś poszło nie tak',
      statusCode: code,
    );
  }

  /// DRF zwraca {"detail": "..."} albo {"pole": ["komunikat"]}
  static String? _firstMessage(dynamic data) {
    if (data is String) return data;
    if (data is List && data.isNotEmpty) return _firstMessage(data.first);
    if (data is Map && data.isNotEmpty) {
      if (data['detail'] != null) return _firstMessage(data['detail']);
      final entry = data.entries.first;
      final msg = _firstMessage(entry.value);
      if (msg == null) return null;
      return entry.key == 'non_field_errors' ? msg : '${entry.key}: $msg';
    }
    return null;
  }

  @override
  String toString() => message;
}
