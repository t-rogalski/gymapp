// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      id: _idFromJson(json['id']),
      username: json['username'] as String,
      birthYear: (json['birth_year'] as num).toInt(),
      heightCm: (json['height_cm'] as num).toInt(),
      weightKg: _doubleFromJson(json['weight_kg']),
      experienceLevel: json['experience_level'] as String? ?? 'beginner',
      goal: json['goal'] as String? ?? '',
      availableEquipment:
          (json['available_equipment'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      injuries:
          (json['injuries'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$$UserModelImplToJson(_$UserModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'birth_year': instance.birthYear,
      'height_cm': instance.heightCm,
      'weight_kg': instance.weightKg,
      'experience_level': instance.experienceLevel,
      'goal': instance.goal,
      'available_equipment': instance.availableEquipment,
      'injuries': instance.injuries,
    };
