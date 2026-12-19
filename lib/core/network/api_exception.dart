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
      return _withFieldLabel(entry.key.toString(), msg);
    }
    return null;
  }

  /// Polish names of API fields, for generic messages such as
  /// "To pole jest wymagane." that do not say which field is wrong.
  static const _fieldLabels = {
    'username': 'Nazwa użytkownika',
    'password': 'Hasło',
    'current_password': 'Obecne hasło',
    'new_password': 'Nowe hasło',
    'new_password_confirmation': 'Powtórzone hasło',
    'birth_year': 'Rok urodzenia',
    'height_cm': 'Wzrost',
    'weight_kg': 'Waga',
    'name': 'Nazwa',
  };

  /// Never shows the raw (English) field key to the user.
  static String _withFieldLabel(String field, String message) {
    final label = _fieldLabels[field];
    if (label == null || message.startsWith(label)) return message;
    return '$label: $message';
  }

  @override
  String toString() => message;
}
