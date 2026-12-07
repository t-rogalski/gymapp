// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'generated_plan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ScoredExerciseImpl _$$ScoredExerciseImplFromJson(Map<String, dynamic> json) =>
    _$ScoredExerciseImpl(
      exercise: ExerciseCatalogModel.fromJson(
        json['exercise'] as Map<String, dynamic>,
      ),
      score: (json['score'] as num).toDouble(),
    );

Map<String, dynamic> _$$ScoredExerciseImplToJson(
  _$ScoredExerciseImpl instance,
) => <String, dynamic>{'exercise': instance.exercise, 'score': instance.score};

_$ExercisePrescriptionImpl _$$ExercisePrescriptionImplFromJson(
  Map<String, dynamic> json,
) => _$ExercisePrescriptionImpl(
  sets: (json['sets'] as num).toInt(),
  repsMin: (json['reps_min'] as num).toInt(),
  repsMax: (json['reps_max'] as num).toInt(),
  rir: (json['rir'] as num?)?.toInt(),
  restSeconds: (json['rest_sec'] as num).toInt(),
);

Map<String, dynamic> _$$ExercisePrescriptionImplToJson(
  _$ExercisePrescriptionImpl instance,
) => <String, dynamic>{
  'sets': instance.sets,
  'reps_min': instance.repsMin,
  'reps_max': instance.repsMax,
  'rir': instance.rir,
  'rest_sec': instance.restSeconds,
};

_$ExerciseSlotImpl _$$ExerciseSlotImplFromJson(Map<String, dynamic> json) =>
    _$ExerciseSlotImpl(
      order: (json['order'] as num?)?.toInt() ?? 0,
      movementPattern: json['movement_pattern'] as String,
      role:
          $enumDecodeNullable(
            _$SlotRoleEnumMap,
            json['role'],
            unknownValue: SlotRole.unknown,
          ) ??
          SlotRole.unknown,
      selectedExercise: json['selected_exercise'] == null
          ? null
          : ScoredExercise.fromJson(
              json['selected_exercise'] as Map<String, dynamic>,
            ),
      alternatives:
          (json['alternatives'] as List<dynamic>?)
              ?.map((e) => ScoredExercise.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      prescription: ExercisePrescription.fromJson(
        json['prescription'] as Map<String, dynamic>,
      ),
      repPrescription: json['rep_prescription'] == null
          ? null
          : ExercisePrescription.fromJson(
              json['rep_prescription'] as Map<String, dynamic>,
            ),
      timePrescription: json['time_prescription'] == null
          ? null
          : ExercisePrescription.fromJson(
              json['time_prescription'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$$ExerciseSlotImplToJson(_$ExerciseSlotImpl instance) =>
    <String, dynamic>{
      'order': instance.order,
      'movement_pattern': instance.movementPattern,
      'role': _$SlotRoleEnumMap[instance.role]!,
      'selected_exercise': instance.selectedExercise,
      'alternatives': instance.alternatives,
      'prescription': instance.prescription,
      'rep_prescription': instance.repPrescription,
      'time_prescription': instance.timePrescription,
    };

const _$SlotRoleEnumMap = {
  SlotRole.primary: 'primary',
  SlotRole.secondary: 'secondary',
  SlotRole.accessory: 'accessory',
  SlotRole.unknown: 'unknown',
};

_$TrainingDayImpl _$$TrainingDayImplFromJson(Map<String, dynamic> json) =>
    _$TrainingDayImpl(
      dayNumber: (json['day_number'] as num).toInt(),
      weekDay: (json['week_day'] as num?)?.toInt(),
      name: json['name'] as String,
      slots: (json['slots'] as List<dynamic>)
          .map((e) => ExerciseSlot.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$TrainingDayImplToJson(_$TrainingDayImpl instance) =>
    <String, dynamic>{
      'day_number': instance.dayNumber,
      'week_day': instance.weekDay,
      'name': instance.name,
      'slots': instance.slots,
    };

_$GeneratedPlanImpl _$$GeneratedPlanImplFromJson(Map<String, dynamic> json) =>
    _$GeneratedPlanImpl(
      name: json['name'] as String,
      daysPerWeek: (json['days_per_week'] as num).toInt(),
      experienceLevel: json['experience_level'] as String,
      goal: json['goal'] as String?,
      splitName: json['split_name'] as String? ?? '',
      recommendedSchedule:
          (json['recommended_schedule'] as List<dynamic>?)
              ?.map((e) => ScheduleDay.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      days: (json['days'] as List<dynamic>)
          .map((e) => TrainingDay.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$GeneratedPlanImplToJson(_$GeneratedPlanImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'days_per_week': instance.daysPerWeek,
      'experience_level': instance.experienceLevel,
      'goal': instance.goal,
      'split_name': instance.splitName,
      'recommended_schedule': instance.recommendedSchedule,
      'days': instance.days,
    };
