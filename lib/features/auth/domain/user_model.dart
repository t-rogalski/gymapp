import 'dart:math';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

String _idFromJson(Object? v) => v.toString();
double _doubleFromJson(Object? v) =>
    v is num ? v.toDouble() : double.parse(v.toString());

@freezed
class UserModel with _$UserModel {
  const UserModel._();

  const factory UserModel({
    @JsonKey(fromJson: _idFromJson) required String id,
    required String username,
    required int birthYear,
    required int heightCm,
    @JsonKey(fromJson: _doubleFromJson) required double weightKg,
    @Default('beginner') String experienceLevel,
    @Default('') String goal,
    @Default(<String>[]) List<String> availableEquipment,
    @Default(<String>[]) List<String> injuries,
  }) = _UserModel;

  String get initials =>
      username.substring(0, min(2, username.length)).toUpperCase();

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}
