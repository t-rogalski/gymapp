import 'training_models.dart';

class WorkoutSetSubmission {
  const WorkoutSetSubmission({
    required this.exerciseIndex,
    required this.setNumber,
    required this.loadingScheme,
    required this.value,
    required this.reps,
  });

  final int exerciseIndex;
  final int setNumber;
  final ExerciseLoadingScheme loadingScheme;
  final String value;
  final String reps;

  String get summary {
    final displayValue = value.isEmpty ? '—' : value;
    return switch (loadingScheme) {
      ExerciseLoadingScheme.weight || ExerciseLoadingScheme.bandTension =>
        '$displayValue kg × ${reps.isEmpty ? '—' : reps} powt.',
      ExerciseLoadingScheme.reps => '$displayValue powt.',
      ExerciseLoadingScheme.time => '$displayValue s',
    };
  }
}
