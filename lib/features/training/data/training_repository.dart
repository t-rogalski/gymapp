import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../domain/training_models.dart';

part 'training_repository.g.dart';

class TrainingRepository {
  TrainingRepository(this._dio);

  final Dio _dio;

  Future<List<TrainingPlanModel>> fetchPlans() =>
      _getList('/api/plans/', TrainingPlanModel.fromJson);

  Future<List<ExerciseCatalogModel>> fetchExercises() =>
      _getList('/api/exercises/', ExerciseCatalogModel.fromJson);

  Future<List<TrainingWorkoutModel>> fetchWorkouts(int planId) =>
      _getList('/api/plans/$planId/workouts/', TrainingWorkoutModel.fromJson);

  Future<List<WorkoutExerciseModel>> fetchWorkoutExercises(
    int planId,
    int workoutId,
  ) => _getList(
    '/api/plans/$planId/workouts/$workoutId/exercises/',
    WorkoutExerciseModel.fromJson,
  );

  Future<TrainingPlanModel> createPlan(TrainingPlanDraft draft) async {
    TrainingPlanModel? createdPlan;
    try {
      final response = await _run(
        () => _dio.post<Map<String, dynamic>>(
          '/api/plans/',
          data: {
            'name': draft.name.trim(),
            'days_per_week': draft.workouts.length,
            'mesocycle_weeks': 8,
          },
        ),
      );
      createdPlan = TrainingPlanModel.fromJson(response.data!);

      for (var index = 0; index < draft.workouts.length; index++) {
        final workout = draft.workouts[index];
        final workoutResponse = await _run(
          () => _dio.post<Map<String, dynamic>>(
            '/api/plans/${createdPlan!.id}/workouts/',
            data: {'name': workout.name.trim(), 'day_order': index + 1},
          ),
        );
        final workoutId = TrainingWorkoutModel.fromJson(
          workoutResponse.data!,
        ).id;

        for (var exerciseIndex = 0;
            exerciseIndex < workout.exercises.length;
            exerciseIndex++) {
          final exercise = workout.exercises[exerciseIndex];
          await _run(
            () => _dio.post<void>(
              '/api/plans/${createdPlan!.id}/workouts/$workoutId/exercises/',
              data: {
                'exercise_id': exercise.exerciseId,
                'position': exerciseIndex + 1,
                'target_sets': exercise.targetSets,
                'rep_min': exercise.repMin,
                'rep_max': exercise.repMax,
                'target_rir': exercise.targetRir,
                'rest_seconds': exercise.restSeconds,
              },
            ),
          );
        }
      }

      return createdPlan;
    } on Object catch (error) {
      if (createdPlan != null) {
        try {
          await _run(
            () => _dio.delete<void>('/api/plans/${createdPlan!.id}/'),
          );
        } on Object catch (cleanupError) {
          final detail = cleanupError is ApiException
              ? cleanupError.message
              : cleanupError.toString();
          throw ApiException(
            'Nie udało się dokończyć tworzenia planu, a jego usunięcie '
            'również się nie powiodło. Plan ${createdPlan.id} może być '
            'niekompletny. $detail',
          );
        }
      }
      if (error is DioException) throw ApiException.fromDio(error);
      rethrow;
    }
  }

  Future<List<T>> _getList<T>(
    String path,
    T Function(Map<String, dynamic>) fromJson,
  ) => _run(() async {
    final response = await _dio.get<List<dynamic>>(path);
    return (response.data ?? const [])
        .map((item) => fromJson(Map<String, dynamic>.from(item as Map)))
        .toList();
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
TrainingRepository trainingRepository(TrainingRepositoryRef ref) =>
    TrainingRepository(ref.watch(dioProvider));
