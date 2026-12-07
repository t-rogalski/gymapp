// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan_volume.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$VolumeSessionImpl _$$VolumeSessionImplFromJson(Map<String, dynamic> json) =>
    _$VolumeSessionImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
    );

Map<String, dynamic> _$$VolumeSessionImplToJson(_$VolumeSessionImpl instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

_$SessionVolumeImpl _$$SessionVolumeImplFromJson(Map<String, dynamic> json) =>
    _$SessionVolumeImpl(
      sessionId: (json['session_id'] as num).toInt(),
      sets: (json['sets'] as num).toDouble(),
      status:
          $enumDecodeNullable(
            _$VolumeStatusEnumMap,
            json['status'],
            unknownValue: VolumeStatus.unknown,
          ) ??
          VolumeStatus.unknown,
      intensity: (json['intensity'] as num?)?.toDouble() ?? 0,
      trained: json['trained'] as bool? ?? false,
    );

Map<String, dynamic> _$$SessionVolumeImplToJson(_$SessionVolumeImpl instance) =>
    <String, dynamic>{
      'session_id': instance.sessionId,
      'sets': instance.sets,
      'status': _$VolumeStatusEnumMap[instance.status]!,
      'intensity': instance.intensity,
      'trained': instance.trained,
    };

const _$VolumeStatusEnumMap = {
  VolumeStatus.low: 'low',
  VolumeStatus.ok: 'ok',
  VolumeStatus.high: 'high',
  VolumeStatus.unknown: 'unknown',
};

_$MuscleTargetImpl _$$MuscleTargetImplFromJson(Map<String, dynamic> json) =>
    _$MuscleTargetImpl(
      weeklyMin: (json['weekly_min'] as num).toDouble(),
      weeklyIdeal: (json['weekly_ideal'] as num).toDouble(),
      weeklyMax: (json['weekly_max'] as num).toDouble(),
      sessionMin: (json['session_min'] as num).toDouble(),
      sessionIdeal: (json['session_ideal'] as num).toDouble(),
      sessionMax: (json['session_max'] as num).toDouble(),
      freqMin: (json['freq_min'] as num).toInt(),
      freqMax: (json['freq_max'] as num).toInt(),
    );

Map<String, dynamic> _$$MuscleTargetImplToJson(_$MuscleTargetImpl instance) =>
    <String, dynamic>{
      'weekly_min': instance.weeklyMin,
      'weekly_ideal': instance.weeklyIdeal,
      'weekly_max': instance.weeklyMax,
      'session_min': instance.sessionMin,
      'session_ideal': instance.sessionIdeal,
      'session_max': instance.sessionMax,
      'freq_min': instance.freqMin,
      'freq_max': instance.freqMax,
    };

_$MuscleContributionImpl _$$MuscleContributionImplFromJson(
  Map<String, dynamic> json,
) => _$MuscleContributionImpl(
  exerciseId: (json['exercise_id'] as num).toInt(),
  name: json['name'] as String,
  sets: (json['sets'] as num).toDouble(),
  direct: json['direct'] as bool? ?? true,
);

Map<String, dynamic> _$$MuscleContributionImplToJson(
  _$MuscleContributionImpl instance,
) => <String, dynamic>{
  'exercise_id': instance.exerciseId,
  'name': instance.name,
  'sets': instance.sets,
  'direct': instance.direct,
};

_$MuscleVolumeImpl _$$MuscleVolumeImplFromJson(Map<String, dynamic> json) =>
    _$MuscleVolumeImpl(
      group: json['group'] as String,
      weeklySets: (json['weekly_sets'] as num).toDouble(),
      directSets: (json['direct_sets'] as num?)?.toDouble() ?? 0,
      indirectSets: (json['indirect_sets'] as num?)?.toDouble() ?? 0,
      frequency: (json['frequency'] as num).toInt(),
      status:
          $enumDecodeNullable(
            _$VolumeStatusEnumMap,
            json['status'],
            unknownValue: VolumeStatus.unknown,
          ) ??
          VolumeStatus.unknown,
      perSession:
          (json['per_session'] as List<dynamic>?)
              ?.map((e) => SessionVolume.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      target: MuscleTarget.fromJson(json['target'] as Map<String, dynamic>),
      contributions:
          (json['contributions'] as List<dynamic>?)
              ?.map(
                (e) => MuscleContribution.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$MuscleVolumeImplToJson(_$MuscleVolumeImpl instance) =>
    <String, dynamic>{
      'group': instance.group,
      'weekly_sets': instance.weeklySets,
      'direct_sets': instance.directSets,
      'indirect_sets': instance.indirectSets,
      'frequency': instance.frequency,
      'status': _$VolumeStatusEnumMap[instance.status]!,
      'per_session': instance.perSession,
      'target': instance.target,
      'contributions': instance.contributions,
    };

_$GroupVolumeImpl _$$GroupVolumeImplFromJson(Map<String, dynamic> json) =>
    _$GroupVolumeImpl(
      weeklySets: (json['weekly_sets'] as num).toDouble(),
      frequency: (json['frequency'] as num?)?.toInt() ?? 0,
      status:
          $enumDecodeNullable(
            _$VolumeStatusEnumMap,
            json['status'],
            unknownValue: VolumeStatus.unknown,
          ) ??
          VolumeStatus.unknown,
      perSession:
          (json['per_session'] as List<dynamic>?)
              ?.map((e) => SessionVolume.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      target: MuscleTarget.fromJson(json['target'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$GroupVolumeImplToJson(_$GroupVolumeImpl instance) =>
    <String, dynamic>{
      'weekly_sets': instance.weeklySets,
      'frequency': instance.frequency,
      'status': _$VolumeStatusEnumMap[instance.status]!,
      'per_session': instance.perSession,
      'target': instance.target,
    };

_$VolumeWarningImpl _$$VolumeWarningImplFromJson(Map<String, dynamic> json) =>
    _$VolumeWarningImpl(
      code: json['code'] as String,
      muscle: json['muscle'] as String,
      message: json['message'] as String,
    );

Map<String, dynamic> _$$VolumeWarningImplToJson(_$VolumeWarningImpl instance) =>
    <String, dynamic>{
      'code': instance.code,
      'muscle': instance.muscle,
      'message': instance.message,
    };

_$PlanVolumeImpl _$$PlanVolumeImplFromJson(Map<String, dynamic> json) =>
    _$PlanVolumeImpl(
      sessions:
          (json['sessions'] as List<dynamic>?)
              ?.map((e) => VolumeSession.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      muscles:
          (json['muscles'] as Map<String, dynamic>?)?.map(
            (k, e) =>
                MapEntry(k, MuscleVolume.fromJson(e as Map<String, dynamic>)),
          ) ??
          const {},
      groups:
          (json['groups'] as Map<String, dynamic>?)?.map(
            (k, e) =>
                MapEntry(k, GroupVolume.fromJson(e as Map<String, dynamic>)),
          ) ??
          const {},
      warnings:
          (json['warnings'] as List<dynamic>?)
              ?.map((e) => VolumeWarning.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$PlanVolumeImplToJson(_$PlanVolumeImpl instance) =>
    <String, dynamic>{
      'sessions': instance.sessions,
      'muscles': instance.muscles,
      'groups': instance.groups,
      'warnings': instance.warnings,
    };
