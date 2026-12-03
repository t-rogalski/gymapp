import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/training_repository.dart';
import '../../data/training_plan_editor_repository.dart';
import '../../domain/training_models.dart';

part 'training_provider.g.dart';

@riverpod
Future<List<TrainingPlanModel>> trainingPlans(TrainingPlansRef ref) =>
    ref.watch(trainingRepositoryProvider).fetchPlans();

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

@riverpod
Future<List<WorkoutExerciseModel>> workoutExercises(
  WorkoutExercisesRef ref,
  int planId,
  int workoutId,
) => ref
    .watch(trainingRepositoryProvider)
    .fetchWorkoutExercises(planId, workoutId);
