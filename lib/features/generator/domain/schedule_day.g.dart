// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schedule_day.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ScheduleDayImpl _$$ScheduleDayImplFromJson(Map<String, dynamic> json) =>
    _$ScheduleDayImpl(
      dayOfWeek: (json['day_of_week'] as num).toInt(),
      workoutName: json['workout_name'] as String?,
      isRest: json['is_rest'] as bool,
    );

Map<String, dynamic> _$$ScheduleDayImplToJson(_$ScheduleDayImpl instance) =>
    <String, dynamic>{
      'day_of_week': instance.dayOfWeek,
      'workout_name': instance.workoutName,
      'is_rest': instance.isRest,
    };
