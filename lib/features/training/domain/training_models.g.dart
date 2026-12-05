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
  mesocycleWeeks: (json['mesocycle_weeks'] as num?)?.toInt(),
  isGenerated: json['is_generated'] as bool? ?? false,
);

Map<String, dynamic> _$$TrainingPlanModelImplToJson(
  _$TrainingPlanModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'created_at': instance.createdAt?.toIso8601String(),
  'days_per_week': instance.daysPerWeek,
  'mesocycle_weeks': instance.mesocycleWeeks,
  'is_generated': instance.isGenerated,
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

_$ExerciseCatalogModelImpl _$$ExerciseCatalogModelImplFromJson(
  Map<String, dynamic> json,
) => _$ExerciseCatalogModelImpl(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  equipment: json['equipment'] as String? ?? '',
  primaryMuscles:
      (json['primary_muscles'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  secondaryMuscles:
      (json['secondary_muscles'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
);

Map<String, dynamic> _$$ExerciseCatalogModelImplToJson(
  _$ExerciseCatalogModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'equipment': instance.equipment,
  'primary_muscles': instance.primaryMuscles,
  'secondary_muscles': instance.secondaryMuscles,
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
  repMin: (json['rep_min'] as num).toInt(),
  repMax: (json['rep_max'] as num).toInt(),
  targetRir: (json['target_rir'] as num).toInt(),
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
  'target_rir': instance.targetRir,
  'rest_seconds': instance.restSeconds,
};

const _$ExerciseLoadingSchemeEnumMap = {
  ExerciseLoadingScheme.weight: 'weight',
  ExerciseLoadingScheme.reps: 'reps',
  ExerciseLoadingScheme.time: 'time',
  ExerciseLoadingScheme.bandTension: 'band_tension',
};
