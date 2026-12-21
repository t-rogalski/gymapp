// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'training_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TrainingPlanModelImpl _$$TrainingPlanModelImplFromJson(
  Map<String, dynamic> json,
) => _$TrainingPlanModelImpl(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  daysPerWeek: (json['days_per_week'] as num).toInt(),
  experienceLevel: json['experience_level'] as String? ?? 'intermediate',
  goal: json['goal'] as String?,
  mesocycleWeeks: (json['mesocycle_weeks'] as num?)?.toInt(),
  isGenerated: json['is_generated'] as bool? ?? false,
  recommendedSchedule: (json['recommended_schedule'] as List<dynamic>?)
      ?.map((e) => e as String?)
      .toList(),
  isActive: json['is_active'] as bool? ?? false,
);

Map<String, dynamic> _$$TrainingPlanModelImplToJson(
  _$TrainingPlanModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'created_at': instance.createdAt?.toIso8601String(),
  'days_per_week': instance.daysPerWeek,
  'experience_level': instance.experienceLevel,
  'goal': instance.goal,
  'mesocycle_weeks': instance.mesocycleWeeks,
  'is_generated': instance.isGenerated,
  'recommended_schedule': instance.recommendedSchedule,
  'is_active': instance.isActive,
};

_$TrainingWorkoutModelImpl _$$TrainingWorkoutModelImplFromJson(
  Map<String, dynamic> json,
) => _$TrainingWorkoutModelImpl(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  dayOrder: (json['day_order'] as num).toInt(),
);

Map<String, dynamic> _$$TrainingWorkoutModelImplToJson(
  _$TrainingWorkoutModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'day_order': instance.dayOrder,
};

_$ActivePlanProgressModelImpl _$$ActivePlanProgressModelImplFromJson(
  Map<String, dynamic> json,
) => _$ActivePlanProgressModelImpl(
  planId: (json['plan_id'] as num).toInt(),
  planName: json['plan_name'] as String,
  currentWeek: (json['current_week'] as num).toInt(),
  mesocycleWeeks: (json['mesocycle_weeks'] as num?)?.toInt(),
  isComplete: json['is_complete'] as bool,
  nextWorkoutId: (json['next_workout_id'] as num?)?.toInt(),
  nextWorkoutName: json['next_workout_name'] as String?,
);

Map<String, dynamic> _$$ActivePlanProgressModelImplToJson(
  _$ActivePlanProgressModelImpl instance,
) => <String, dynamic>{
  'plan_id': instance.planId,
  'plan_name': instance.planName,
  'current_week': instance.currentWeek,
  'mesocycle_weeks': instance.mesocycleWeeks,
  'is_complete': instance.isComplete,
  'next_workout_id': instance.nextWorkoutId,
  'next_workout_name': instance.nextWorkoutName,
};

_$StartedWorkoutSessionModelImpl _$$StartedWorkoutSessionModelImplFromJson(
  Map<String, dynamic> json,
) => _$StartedWorkoutSessionModelImpl(
  sessionId: (json['session_id'] as num).toInt(),
  weekNumber: (json['week_number'] as num).toInt(),
);

Map<String, dynamic> _$$StartedWorkoutSessionModelImplToJson(
  _$StartedWorkoutSessionModelImpl instance,
) => <String, dynamic>{
  'session_id': instance.sessionId,
  'week_number': instance.weekNumber,
};

_$ExerciseCatalogModelImpl _$$ExerciseCatalogModelImplFromJson(
  Map<String, dynamic> json,
) => _$ExerciseCatalogModelImpl(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  movementPattern: json['movement_pattern'] as String? ?? '',
  loadingScheme:
      $enumDecodeNullable(
        _$ExerciseLoadingSchemeEnumMap,
        json['loading_scheme'],
      ) ??
      ExerciseLoadingScheme.weight,
  equipment: json['equipment'] as String? ?? '',
  rirOnly: json['rir_only'] as bool? ?? false,
  muscleWeights:
      (json['muscle_weights'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ) ??
      const {},
);

Map<String, dynamic> _$$ExerciseCatalogModelImplToJson(
  _$ExerciseCatalogModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'movement_pattern': instance.movementPattern,
  'loading_scheme': _$ExerciseLoadingSchemeEnumMap[instance.loadingScheme]!,
  'equipment': instance.equipment,
  'rir_only': instance.rirOnly,
  'muscle_weights': instance.muscleWeights,
};

const _$ExerciseLoadingSchemeEnumMap = {
  ExerciseLoadingScheme.weight: 'weight',
  ExerciseLoadingScheme.reps: 'reps',
  ExerciseLoadingScheme.time: 'time',
  ExerciseLoadingScheme.bandTension: 'band_tension',
};

_$WorkoutExerciseModelImpl _$$WorkoutExerciseModelImplFromJson(
  Map<String, dynamic> json,
) => _$WorkoutExerciseModelImpl(
  id: (json['id'] as num).toInt(),
  exerciseId: (json['exercise_id'] as num).toInt(),
  loadingScheme: $enumDecode(
    _$ExerciseLoadingSchemeEnumMap,
    json['loading_scheme'],
  ),
  position: (json['position'] as num).toInt(),
  targetSets: (json['target_sets'] as num).toInt(),
  repMin: (json['rep_min'] as num?)?.toInt(),
  repMax: (json['rep_max'] as num?)?.toInt(),
  rirOnly: json['rir_only'] as bool? ?? false,
  targetRir: (json['target_rir'] as num?)?.toInt(),
  restSeconds: (json['rest_seconds'] as num).toInt(),
);

Map<String, dynamic> _$$WorkoutExerciseModelImplToJson(
  _$WorkoutExerciseModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'exercise_id': instance.exerciseId,
  'loading_scheme': _$ExerciseLoadingSchemeEnumMap[instance.loadingScheme]!,
  'position': instance.position,
  'target_sets': instance.targetSets,
  'rep_min': instance.repMin,
  'rep_max': instance.repMax,
  'rir_only': instance.rirOnly,
  'target_rir': instance.targetRir,
  'rest_seconds': instance.restSeconds,
};
