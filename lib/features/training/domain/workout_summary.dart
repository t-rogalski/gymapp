import 'training_models.dart';

/// Rough working time of one set when it is not timed.
const _secondsPerSet = 40;

/// Moving between exercises (setup, warm-up set).
const _secondsPerExercise = 90;

/// At-a-glance numbers for a workout card.
class WorkoutSummary {
  const WorkoutSummary({
    required this.exerciseCount,
    required this.setCount,
    required this.minutes,
    required this.topMuscles,
  });

  factory WorkoutSummary.of(
    List<WorkoutExerciseModel> items,
    Map<int, ExerciseCatalogModel> exercisesById,
  ) {
    var seconds = 0;
    final directSets = <String, double>{};
    for (final item in items) {
      final timed = item.loadingScheme == ExerciseLoadingScheme.time;
      final work = timed ? (item.repMax ?? _secondsPerSet) : _secondsPerSet;
      seconds +=
          _secondsPerExercise +
          item.targetSets * work +
          (item.targetSets - 1) * item.restSeconds;
      final weights = exercisesById[item.exerciseId]?.muscleWeights ?? {};
      for (final MapEntry(key: muscle, value: weight) in weights.entries) {
        if (weight < ExerciseCatalogModel.primaryWeightThreshold) continue;
        directSets[muscle] = (directSets[muscle] ?? 0) + item.targetSets;
      }
    }
    final ranked = directSets.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return WorkoutSummary(
      exerciseCount: items.length,
      setCount: items.fold(0, (sum, item) => sum + item.targetSets),
      minutes: items.isEmpty ? 0 : (seconds / 60 / 5).round() * 5,
      topMuscles: [for (final entry in ranked.take(3)) entry.key],
    );
  }

  final int exerciseCount;
  final int setCount;
  final int minutes;

  /// Muscle keys trained directly the most, best first (max 3).
  final List<String> topMuscles;
}

/// Polish plural for "ćwiczenie".
String exercisesLabel(int count) {
  if (count == 1) return '1 ćwiczenie';
  final mod10 = count % 10;
  final mod100 = count % 100;
  final few = mod10 >= 2 && mod10 <= 4 && (mod100 < 12 || mod100 > 14);
  return '$count ${few ? 'ćwiczenia' : 'ćwiczeń'}';
}

/// Polish plural for "seria".
String setsLabel(int count) {
  if (count == 1) return '1 seria';
  final mod10 = count % 10;
  final mod100 = count % 100;
  final few = mod10 >= 2 && mod10 <= 4 && (mod100 < 12 || mod100 > 14);
  return '$count ${few ? 'serie' : 'serii'}';
}
