import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../domain/training_models.dart';

part 'training_mutation_repository.g.dart';

class TrainingMutationRepository {
  TrainingMutationRepository(this._dio);

  final Dio _dio;

  Future<void> deletePlan(int planId) =>
      _run(() => _dio.delete<void>('/api/plans/$planId/'));

  Future<TrainingPlanModel> updatePlan({
    required int planId,
    String? name,
    int? daysPerWeek,
  }) => _run(() async {
    final response = await _dio.patch<Map<String, dynamic>>(
      '/api/plans/$planId/',
      data: {
        if (name != null) 'name': name.trim(),
        if (daysPerWeek != null) 'days_per_week': daysPerWeek,
      },
    );
    return TrainingPlanModel.fromJson(response.data!);
  });

  Future<TrainingWorkoutModel> createWorkout({
    required int planId,
    required String name,
    required int dayOrder,
  }) => _run(() async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/api/plans/$planId/workouts/',
      data: {'name': name.trim(), 'day_order': dayOrder},
    );
    return TrainingWorkoutModel.fromJson(response.data!);
  });

  Future<TrainingWorkoutModel> updateWorkout({
    required int planId,
    required int workoutId,
    String? name,
    int? dayOrder,
  }) => _run(() async {
    final response = await _dio.patch<Map<String, dynamic>>(
      '/api/plans/$planId/workouts/$workoutId/',
      data: {
        if (name != null) 'name': name.trim(),
        if (dayOrder != null) 'day_order': dayOrder,
      },
    );
    return TrainingWorkoutModel.fromJson(response.data!);
  });

  Future<List<TrainingWorkoutModel>> reorderWorkouts({
    required int planId,
    required List<TrainingWorkoutModel> currentWorkouts,
    required List<TrainingWorkoutModel> reorderedWorkouts,
  }) async {
    final previousOrder = {
      for (final workout in currentWorkouts) workout.id: workout.dayOrder,
    };
    if (previousOrder.length != reorderedWorkouts.length ||
        previousOrder.keys
            .toSet()
            .difference(reorderedWorkouts.map((workout) => workout.id).toSet())
            .isNotEmpty) {
      throw ArgumentError('The workout lists must contain the same workouts.');
    }

    final attempted = <TrainingWorkoutModel>[];
    try {
      for (final workout in reorderedWorkouts) {
        if (previousOrder[workout.id] == workout.dayOrder) continue;
        attempted.add(workout);
        await updateWorkout(
          planId: planId,
          workoutId: workout.id,
          dayOrder: workout.dayOrder,
        );
      }
    } on Object catch (error) {
      try {
        for (final workout in attempted.reversed) {
          await updateWorkout(
            planId: planId,
            workoutId: workout.id,
            dayOrder: previousOrder[workout.id],
          );
        }
      } on Object catch (rollbackError) {
        throw ApiException(
          'Nie udało się zmienić kolejności treningów ($error), '
          'a przywrócenie poprzedniej kolejności też się nie powiodło '
          '($rollbackError).',
        );
      }
      rethrow;
    }
    return reorderedWorkouts;
  }

  Future<void> deleteWorkout(int planId, int workoutId) =>
      _run(() => _dio.delete<void>('/api/plans/$planId/workouts/$workoutId/'));

  Future<WorkoutExerciseModel> createWorkoutExercise({
    required int planId,
    required int workoutId,
    required int position,
    required WorkoutExerciseDraft exercise,
  }) => _saveWorkoutExercise(
    planId: planId,
    workoutId: workoutId,
    position: position,
    exercise: exercise,
  );

  Future<WorkoutExerciseModel> updateWorkoutExercise({
    required int planId,
    required int workoutId,
    required int entryId,
    required int position,
    required WorkoutExerciseDraft exercise,
  }) => _saveWorkoutExercise(
    planId: planId,
    workoutId: workoutId,
    entryId: entryId,
    position: position,
    exercise: exercise,
  );

  Future<void> deleteWorkoutExercise({
    required int planId,
    required int workoutId,
    required int entryId,
  }) => _run(
    () => _dio.delete<void>(
      '/api/plans/$planId/workouts/$workoutId/exercises/$entryId/',
    ),
  );

  Future<WorkoutExerciseModel> _saveWorkoutExercise({
    required int planId,
    required int workoutId,
    required int position,
    required WorkoutExerciseDraft exercise,
    int? entryId,
  }) => _run(() async {
    final path =
        '/api/plans/$planId/workouts/$workoutId/exercises/'
        '${entryId == null ? '' : '$entryId/'}';
    final data = {
      'exercise_id': exercise.exerciseId,
      'position': position,
      'target_sets': exercise.targetSets,
      'rep_min': exercise.repMin,
      'rep_max': exercise.repMax,
      'target_rir': exercise.targetRir,
      'rest_seconds': exercise.restSeconds,
    };
    final response = entryId == null
        ? await _dio.post<Map<String, dynamic>>(path, data: data)
        : await _dio.patch<Map<String, dynamic>>(path, data: data);
    return WorkoutExerciseModel.fromJson(response.data!);
  });

  Future<T> _run<T>(Future<T> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}

@Riverpod(keepAlive: true)
TrainingMutationRepository trainingMutationRepository(
  TrainingMutationRepositoryRef ref,
) => TrainingMutationRepository(ref.watch(dioProvider));
