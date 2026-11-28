// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'generator_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GeneratorConfigImpl _$$GeneratorConfigImplFromJson(
  Map<String, dynamic> json,
) => _$GeneratorConfigImpl(
  goals:
      (json['goals'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  level: json['level'] as String? ?? 'intermediate',
  daysPerWeek: (json['days_per_week'] as num?)?.toInt() ?? 4,
  availableEquipment:
      (json['available_equipment'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  sessionMinutes: (json['session_minutes'] as num?)?.toInt() ?? 60,
  injuredJoints:
      (json['injured_joints'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  seed: (json['seed'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$GeneratorConfigImplToJson(
  _$GeneratorConfigImpl instance,
) => <String, dynamic>{
  'goals': instance.goals,
  'level': instance.level,
  'days_per_week': instance.daysPerWeek,
  'available_equipment': instance.availableEquipment,
  'session_minutes': instance.sessionMinutes,
  'injured_joints': instance.injuredJoints,
  'seed': instance.seed,
};
