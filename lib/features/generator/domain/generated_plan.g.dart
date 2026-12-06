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
      movementPattern: json['movement_pattern'] as String,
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
    );

Map<String, dynamic> _$$ExerciseSlotImplToJson(_$ExerciseSlotImpl instance) =>
    <String, dynamic>{
      'movement_pattern': instance.movementPattern,
      'selected_exercise': instance.selectedExercise,
      'alternatives': instance.alternatives,
      'prescription': instance.prescription,
    };

_$TrainingDayImpl _$$TrainingDayImplFromJson(Map<String, dynamic> json) =>
    _$TrainingDayImpl(
      dayNumber: (json['day_number'] as num).toInt(),
      name: json['name'] as String,
      slots: (json['slots'] as List<dynamic>)
          .map((e) => ExerciseSlot.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$TrainingDayImplToJson(_$TrainingDayImpl instance) =>
    <String, dynamic>{
      'day_number': instance.dayNumber,
      'name': instance.name,
      'slots': instance.slots,
    };

_$GeneratedPlanImpl _$$GeneratedPlanImplFromJson(Map<String, dynamic> json) =>
    _$GeneratedPlanImpl(
      name: json['name'] as String,
      daysPerWeek: (json['days_per_week'] as num).toInt(),
      experienceLevel: json['experience_level'] as String,
      days: (json['days'] as List<dynamic>)
          .map((e) => TrainingDay.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$GeneratedPlanImplToJson(_$GeneratedPlanImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'days_per_week': instance.daysPerWeek,
      'experience_level': instance.experienceLevel,
      'days': instance.days,
    };
