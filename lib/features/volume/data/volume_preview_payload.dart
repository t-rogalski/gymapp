import '../../training/domain/training_models.dart';

/// Editor drafts -> `POST /api/volume/preview/` body. Sessions get stable
/// 1-based ids; exercises with an invalid rep range are skipped instead of
/// failing the whole preview.
Map<String, dynamic> volumePreviewPayload(List<WorkoutDraft> workouts) => {
  'sessions': [
    for (var index = 0; index < workouts.length; index++)
      {
        'id': index + 1,
        'name': workouts[index].name.trim().isEmpty
            ? 'Trening ${index + 1}'
            : workouts[index].name.trim(),
        'exercises': [
          for (final exercise in workouts[index].exercises)
            if (exercise.repMax >= exercise.repMin)
              {
                'exercise_id': exercise.exerciseId,
                'sets': exercise.targetSets,
                'reps_min': exercise.repMin,
                'reps_max': exercise.repMax,
              },
        ],
      },
  ],
};

bool hasPreviewableExercises(List<WorkoutDraft> workouts) => workouts.any(
  (workout) => workout.exercises.any(
    (exercise) => exercise.repMax >= exercise.repMin && exercise.targetSets > 0,
  ),
);
