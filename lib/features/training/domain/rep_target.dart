import 'training_models.dart';

const defaultRepMin = 8;
const defaultRepMax = 12;

/// Rep target text; RIR-only exercises (no range) are prescribed by RIR.
String repTargetLabel({
  required int? repMin,
  required int? repMax,
  required int? rir,
  String unit = 'powt.',
}) {
  if (repMin == null || repMax == null) {
    return rir == null ? 'powt. z zapasem' : 'do RIR $rir';
  }
  final range = repMin == repMax ? '$repMin' : '$repMin–$repMax';
  return '$range $unit';
}

extension WorkoutExerciseDraftExercise on WorkoutExerciseDraft {
  bool get isRirOnly => repMin == null || repMax == null;

  /// Swap the exercise, dropping or restoring the rep range to fit it.
  WorkoutExerciseDraft withExercise(ExerciseCatalogModel exercise) => copyWith(
    exerciseId: exercise.id,
    repMin: exercise.rirOnly ? null : repMin ?? defaultRepMin,
    repMax: exercise.rirOnly ? null : repMax ?? defaultRepMax,
  );
}
