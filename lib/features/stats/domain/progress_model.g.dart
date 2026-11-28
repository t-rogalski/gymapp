// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'progress_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProgressEntryImpl _$$ProgressEntryImplFromJson(Map<String, dynamic> json) =>
    _$ProgressEntryImpl(
      date: DateTime.parse(json['date'] as String),
      weightKg: (json['weight_kg'] as num).toDouble(),
      workoutsThisWeek: (json['workouts_this_week'] as num).toInt(),
      totalVolume: (json['total_volume'] as num).toInt(),
      personalRecords: (json['personal_records'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$ProgressEntryImplToJson(_$ProgressEntryImpl instance) =>
    <String, dynamic>{
      'date': instance.date.toIso8601String(),
      'weight_kg': instance.weightKg,
      'workouts_this_week': instance.workoutsThisWeek,
      'total_volume': instance.totalVolume,
      'personal_records': instance.personalRecords,
    };

_$MuscleStatsImpl _$$MuscleStatsImplFromJson(Map<String, dynamic> json) =>
    _$MuscleStatsImpl(
      muscle: json['muscle'] as String,
      exercisesCount: (json['exercises_count'] as num).toInt(),
      percentage: (json['percentage'] as num).toDouble(),
    );

Map<String, dynamic> _$$MuscleStatsImplToJson(_$MuscleStatsImpl instance) =>
    <String, dynamic>{
      'muscle': instance.muscle,
      'exercises_count': instance.exercisesCount,
      'percentage': instance.percentage,
    };
