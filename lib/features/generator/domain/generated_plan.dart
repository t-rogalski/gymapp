import 'package:freezed_annotation/freezed_annotation.dart';

import '../../training/domain/training_models.dart';
import 'schedule_day.dart';
import 'slot_role.dart';

export 'schedule_day.dart';
export 'slot_role.dart';

part 'generated_plan.freezed.dart';
part 'generated_plan.g.dart';

@freezed
class ScoredExercise with _$ScoredExercise {
  const factory ScoredExercise({
    required ExerciseCatalogModel exercise,
    required double score,
  }) = _ScoredExercise;

  factory ScoredExercise.fromJson(Map<String, dynamic> json) =>
      _$ScoredExerciseFromJson(json);
}

@freezed
class ExercisePrescription with _$ExercisePrescription {
  const factory ExercisePrescription({
    required int sets,
    @JsonKey(name: 'reps_min') required int repsMin,
    @JsonKey(name: 'reps_max') required int repsMax,
    int? rir,
    @JsonKey(name: 'rest_sec') required int restSeconds,
  }) = _ExercisePrescription;

  factory ExercisePrescription.fromJson(Map<String, dynamic> json) =>
      _$ExercisePrescriptionFromJson(json);
}

@freezed
class ExerciseSlot with _$ExerciseSlot {
  const ExerciseSlot._();

  const factory ExerciseSlot({
    @Default(0) int order,
    @JsonKey(name: 'movement_pattern') required String movementPattern,
    @JsonKey(unknownEnumValue: SlotRole.unknown)
    @Default(SlotRole.unknown)
    SlotRole role,
    @JsonKey(name: 'selected_exercise') ScoredExercise? selectedExercise,
    @Default([]) List<ScoredExercise> alternatives,
    required ExercisePrescription prescription,

    /// Core slots only: backend variants for rep-based and timed exercises.
    @JsonKey(name: 'rep_prescription') ExercisePrescription? repPrescription,
    @JsonKey(name: 'time_prescription') ExercisePrescription? timePrescription,
  }) = _ExerciseSlot;

  factory ExerciseSlot.fromJson(Map<String, dynamic> json) =>
      _$ExerciseSlotFromJson(json);

  /// Selected exercise is prescribed by RIR only (no rep range).
  bool get isRirOnly => selectedExercise?.exercise.rirOnly ?? false;

  ExerciseSlot select(ScoredExercise recommendation) {
    final previous = selectedExercise;
    final updatedAlternatives = [
      ...alternatives.where(
        (candidate) => candidate.exercise.id != recommendation.exercise.id,
      ),
      if (previous != null &&
          previous.exercise.id != recommendation.exercise.id)
        previous,
    ];
    final isTimed =
        recommendation.exercise.loadingScheme == ExerciseLoadingScheme.time;
    final variant = isTimed ? timePrescription : repPrescription;
    return copyWith(
      selectedExercise: recommendation,
      alternatives: updatedAlternatives.take(2).toList(),
      prescription: variant ?? prescription,
    );
  }
}

@freezed
class TrainingDay with _$TrainingDay {
  const factory TrainingDay({
    @JsonKey(name: 'day_number') required int dayNumber,
    @JsonKey(name: 'week_day') int? weekDay,
    required String name,
    required List<ExerciseSlot> slots,
  }) = _TrainingDay;

  factory TrainingDay.fromJson(Map<String, dynamic> json) =>
      _$TrainingDayFromJson(json);
}

@freezed
class GeneratedPlan with _$GeneratedPlan {
  const GeneratedPlan._();

  const factory GeneratedPlan({
    required String name,
    @JsonKey(name: 'days_per_week') required int daysPerWeek,
    @JsonKey(name: 'experience_level') required String experienceLevel,

    /// `hypertrophy` or `strength`; drives the volume targets.
    String? goal,
    @JsonKey(name: 'split_name') @Default('') String splitName,
    @JsonKey(name: 'recommended_schedule')
    @Default([])
    List<ScheduleDay> recommendedSchedule,
    required List<TrainingDay> days,
  }) = _GeneratedPlan;

  factory GeneratedPlan.fromJson(Map<String, dynamic> json) =>
      _$GeneratedPlanFromJson(json);

  bool get isComplete =>
      days.length == daysPerWeek &&
      days.every(
        (day) =>
            day.slots.isNotEmpty &&
            day.slots.every((slot) => slot.selectedExercise != null),
      );

  TrainingPlanDraft toTrainingPlanDraft({required String name}) {
    if (!isComplete) {
      throw StateError('Generated plan is missing selected exercises.');
    }

    return TrainingPlanDraft(
      name: name,
      experienceLevel: experienceLevel,
      goal: goal,
      isGenerated: true,
      recommendedSchedule: recommendedSchedule.length == 7
          ? [
              for (final day in recommendedSchedule)
                day.isRest ? null : day.workoutName,
            ]
          : null,
      workouts: workoutDrafts,
    );
  }

  /// Workouts with the currently selected exercises (slots without a
  /// selection are skipped); used for saving and the volume preview.
  List<WorkoutDraft> get workoutDrafts => [
    for (final day in days)
      WorkoutDraft(
        name: day.name,
        exercises: [
          for (final slot in day.slots)
            if (slot.selectedExercise case final selected?)
              WorkoutExerciseDraft(
                exerciseId: selected.exercise.id,
                targetSets: slot.prescription.sets,
                repMin: slot.isRirOnly ? null : slot.prescription.repsMin,
                repMax: slot.isRirOnly ? null : slot.prescription.repsMax,
                targetRir: slot.prescription.rir,
                restSeconds: slot.prescription.restSeconds,
              ),
        ],
      ),
  ];
}
