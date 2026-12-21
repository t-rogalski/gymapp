import 'package:freezed_annotation/freezed_annotation.dart';

part 'training_models.freezed.dart';
part 'training_models.g.dart';

@JsonEnum(fieldRename: FieldRename.snake)
enum ExerciseLoadingScheme { weight, reps, time, bandTension }

@freezed
class TrainingPlanModel with _$TrainingPlanModel {
  const factory TrainingPlanModel({
    required int id,
    required String name,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'days_per_week') required int daysPerWeek,
    @JsonKey(name: 'experience_level')
    @Default('intermediate')
    String experienceLevel,

    /// `hypertrophy` or `strength`; drives the volume targets.
    String? goal,
    @JsonKey(name: 'mesocycle_weeks') int? mesocycleWeeks,
    @JsonKey(name: 'is_generated') @Default(false) bool isGenerated,
    @JsonKey(name: 'recommended_schedule') List<String?>? recommendedSchedule,
    @JsonKey(name: 'is_active') @Default(false) bool isActive,
  }) = _TrainingPlanModel;

  factory TrainingPlanModel.fromJson(Map<String, dynamic> json) =>
      _$TrainingPlanModelFromJson(json);
}

@freezed
class TrainingWorkoutModel with _$TrainingWorkoutModel {
  const factory TrainingWorkoutModel({
    required int id,
    required String name,
    @JsonKey(name: 'day_order') required int dayOrder,
  }) = _TrainingWorkoutModel;

  factory TrainingWorkoutModel.fromJson(Map<String, dynamic> json) =>
      _$TrainingWorkoutModelFromJson(json);
}

@freezed
class ActivePlanProgressModel with _$ActivePlanProgressModel {
  const factory ActivePlanProgressModel({
    @JsonKey(name: 'plan_id') required int planId,
    @JsonKey(name: 'plan_name') required String planName,
    @JsonKey(name: 'current_week') required int currentWeek,
    @JsonKey(name: 'mesocycle_weeks') int? mesocycleWeeks,
    @JsonKey(name: 'is_complete') required bool isComplete,
    @JsonKey(name: 'next_workout_id') int? nextWorkoutId,
    @JsonKey(name: 'next_workout_name') String? nextWorkoutName,
  }) = _ActivePlanProgressModel;

  factory ActivePlanProgressModel.fromJson(Map<String, dynamic> json) =>
      _$ActivePlanProgressModelFromJson(json);
}

@freezed
class StartedWorkoutSessionModel with _$StartedWorkoutSessionModel {
  const factory StartedWorkoutSessionModel({
    @JsonKey(name: 'session_id') required int sessionId,
    @JsonKey(name: 'week_number') required int weekNumber,
  }) = _StartedWorkoutSessionModel;

  factory StartedWorkoutSessionModel.fromJson(Map<String, dynamic> json) =>
      _$StartedWorkoutSessionModelFromJson(json);
}

@freezed
class ExerciseCatalogModel with _$ExerciseCatalogModel {
  const ExerciseCatalogModel._();

  /// Weight of a muscle the exercise trains directly; the other weight is 0.5.
  static const directWeight = 1.0;

  static bool isDirect(double weight) => weight == directWeight;

  const factory ExerciseCatalogModel({
    required int id,
    required String name,
    @JsonKey(name: 'movement_pattern') @Default('') String movementPattern,
    @JsonKey(name: 'loading_scheme')
    @Default(ExerciseLoadingScheme.weight)
    ExerciseLoadingScheme loadingScheme,
    @Default('') String equipment,

    /// Bodyweight exercise prescribed by RIR only, without a rep range.
    @JsonKey(name: 'rir_only') @Default(false) bool rirOnly,

    /// Muscle -> share of a set (1.0 direct, 0.5 indirect).
    @JsonKey(name: 'muscle_weights')
    @Default({})
    Map<String, double> muscleWeights,
  }) = _ExerciseCatalogModel;

  factory ExerciseCatalogModel.fromJson(Map<String, dynamic> json) =>
      _$ExerciseCatalogModelFromJson(json);

  List<String> get primaryMuscles => _musclesWhere(isDirect);

  List<String> _musclesWhere(bool Function(double weight) test) {
    final entries =
        muscleWeights.entries.where((entry) => test(entry.value)).toList()
          ..sort((a, b) => b.value.compareTo(a.value));
    return entries.map((entry) => entry.key).toList();
  }
}

@freezed
class WorkoutExerciseModel with _$WorkoutExerciseModel {
  const factory WorkoutExerciseModel({
    required int id,
    @JsonKey(name: 'exercise_id') required int exerciseId,
    @JsonKey(name: 'loading_scheme')
    required ExerciseLoadingScheme loadingScheme,
    required int position,
    @JsonKey(name: 'target_sets') required int targetSets,

    /// Null for RIR-only exercises.
    @JsonKey(name: 'rep_min') int? repMin,
    @JsonKey(name: 'rep_max') int? repMax,
    @JsonKey(name: 'rir_only') @Default(false) bool rirOnly,
    @JsonKey(name: 'target_rir') int? targetRir,
    @JsonKey(name: 'rest_seconds') required int restSeconds,
  }) = _WorkoutExerciseModel;

  factory WorkoutExerciseModel.fromJson(Map<String, dynamic> json) =>
      _$WorkoutExerciseModelFromJson(json);
}

@freezed
class WorkoutExerciseDraft with _$WorkoutExerciseDraft {
  const factory WorkoutExerciseDraft({
    int? id,
    required int exerciseId,
    required int targetSets,

    /// Null for RIR-only exercises.
    int? repMin,
    int? repMax,
    int? targetRir,
    required int restSeconds,
  }) = _WorkoutExerciseDraft;
}

@freezed
class WorkoutDraft with _$WorkoutDraft {
  const factory WorkoutDraft({
    int? id,
    required String name,
    @Default([]) List<WorkoutExerciseDraft> exercises,
  }) = _WorkoutDraft;
}

@freezed
class TrainingPlanDraft with _$TrainingPlanDraft {
  const factory TrainingPlanDraft({
    required String name,
    required List<WorkoutDraft> workouts,
    String? experienceLevel,
    String? goal,
    @Default(false) bool isGenerated,

    /// 7 entries (Mon–Sun): workout name or null for a rest day.
    List<String?>? recommendedSchedule,
  }) = _TrainingPlanDraft;
}
