import '../../training/domain/training_models.dart';

/// Editor drafts -> `POST /api/volume/preview/` body. Sessions get stable
/// 1-based ids. Only sets matter for volume, so reps are not sent.
/// [goal] and [experienceLevel] pick the volume targets; without them the
/// user's own goal / level is used.
Map<String, dynamic> volumePreviewPayload(
  List<WorkoutDraft> workouts, {
  String? goal,
  String? experienceLevel,
}) => {
  'goal': ?goal,
  'experience_level': ?experienceLevel,
  'sessions': [
    for (var index = 0; index < workouts.length; index++)
      {
        'id': index + 1,
        'name': workouts[index].name.trim().isEmpty
            ? 'Trening ${index + 1}'
            : workouts[index].name.trim(),
        'exercises': [
          for (final exercise in workouts[index].exercises)
            {'exercise_id': exercise.exerciseId, 'sets': exercise.targetSets},
        ],
      },
  ],
};

bool hasPreviewableExercises(List<WorkoutDraft> workouts) => workouts.any(
  (workout) => workout.exercises.any((exercise) => exercise.targetSets > 0),
);
