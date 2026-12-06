import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/training_repository.dart';
import '../../data/training_plan_editor_repository.dart';
import '../../domain/training_models.dart';

part 'training_provider.g.dart';

@riverpod
Future<List<TrainingPlanModel>> trainingPlans(TrainingPlansRef ref) =>
    ref.watch(trainingRepositoryProvider).fetchPlans();

@riverpod
Future<ActivePlanProgressModel?> activePlanProgress(
  ActivePlanProgressRef ref,
) => ref.watch(trainingRepositoryProvider).fetchActivePlanProgress();

@riverpod
Future<StartedWorkoutSessionModel> startedWorkoutSession(
  StartedWorkoutSessionRef ref,
  int planId,
  int workoutId,
) => ref
    .watch(trainingRepositoryProvider)
    .startWorkoutSession(planId: planId, workoutId: workoutId);

@riverpod
Future<List<ExerciseCatalogModel>> exerciseCatalog(ExerciseCatalogRef ref) =>
    ref.watch(trainingRepositoryProvider).fetchExercises();

@riverpod
Future<List<TrainingWorkoutModel>> planWorkouts(
  PlanWorkoutsRef ref,
  int planId,
) => ref.watch(trainingRepositoryProvider).fetchWorkouts(planId);

@riverpod
Future<List<WorkoutDraft>> editablePlanWorkouts(
  EditablePlanWorkoutsRef ref,
  int planId,
) => ref.watch(trainingPlanEditorRepositoryProvider).fetchWorkouts(planId);

/// How long a workout's exercises stay cached once nothing watches them.
/// The plan screen builds workout cards lazily, so without this every
/// scroll back to a card refetched its exercises.
const workoutExercisesCacheTime = Duration(minutes: 5);

@riverpod
Future<List<WorkoutExerciseModel>> workoutExercises(
  WorkoutExercisesRef ref,
  int planId,
  int workoutId,
) {
  final link = ref.keepAlive();
  Timer? timer;
  ref
    ..onCancel(() => timer = Timer(workoutExercisesCacheTime, link.close))
    ..onResume(() => timer?.cancel())
    ..onDispose(() => timer?.cancel());
  return ref
      .watch(trainingRepositoryProvider)
      .fetchWorkoutExercises(planId, workoutId);
}

@riverpod
Future<List<WorkoutExerciseModel>> prescribedWorkoutExercises(
  PrescribedWorkoutExercisesRef ref,
  int planId,
  int workoutId,
  int weekNumber,
) => ref
    .watch(trainingRepositoryProvider)
    .fetchWorkoutExercises(planId, workoutId, weekNumber: weekNumber);
