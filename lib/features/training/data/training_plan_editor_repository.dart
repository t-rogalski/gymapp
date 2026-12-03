import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/training_models.dart';
import 'training_mutation_repository.dart';
import 'training_repository.dart';

part 'training_plan_editor_repository.g.dart';

class TrainingPlanEditorRepository {
  const TrainingPlanEditorRepository(this._reader, this._writer);

  final TrainingRepository _reader;
  final TrainingMutationRepository _writer;

  Future<List<WorkoutDraft>> fetchWorkouts(int planId) async {
    final workouts = await _reader.fetchWorkouts(planId);
    return Future.wait(
      workouts.map((workout) async {
        final exercises = await _reader.fetchWorkoutExercises(
          planId,
          workout.id,
        );
        return WorkoutDraft(
          id: workout.id,
          name: workout.name,
          exercises: exercises
              .map(
                (exercise) => WorkoutExerciseDraft(
                  id: exercise.id,
                  exerciseId: exercise.exerciseId,
                  targetSets: exercise.targetSets,
                  repMin: exercise.repMin,
                  repMax: exercise.repMax,
                  targetRir: exercise.targetRir,
                  restSeconds: exercise.restSeconds,
                ),
              )
              .toList(),
        );
      }),
    );
  }

  Future<void> savePlan(int planId, TrainingPlanDraft draft) async {
    final existingWorkouts = await _reader.fetchWorkouts(planId);
    final desiredWorkoutIds = draft.workouts
        .map((workout) => workout.id)
        .whereType<int>()
        .toSet();

    await _writer.updatePlan(
      planId: planId,
      name: draft.name,
      daysPerWeek: draft.workouts.length,
    );

    for (final workout in existingWorkouts) {
      if (!desiredWorkoutIds.contains(workout.id)) {
        await _writer.deleteWorkout(planId, workout.id);
      }
    }

    final persistedWorkouts = <(WorkoutDraft, int)>[];
    for (var index = 0; index < draft.workouts.length; index++) {
      final workout = draft.workouts[index];
      final dayOrder = index + 1;
      final id = workout.id == null
          ? (await _writer.createWorkout(
              planId: planId,
              name: workout.name,
              dayOrder: dayOrder,
            )).id
          : (await _writer.updateWorkout(
              planId: planId,
              workoutId: workout.id!,
              name: workout.name,
              dayOrder: dayOrder,
            )).id;
      persistedWorkouts.add((workout, id));
    }

    for (final (workout, workoutId) in persistedWorkouts) {
      await _saveExercises(planId, workoutId, workout.exercises);
    }
  }

  Future<void> _saveExercises(
    int planId,
    int workoutId,
    List<WorkoutExerciseDraft> drafts,
  ) async {
    final existing = await _reader.fetchWorkoutExercises(planId, workoutId);
    final desiredIds = drafts.map((entry) => entry.id).whereType<int>().toSet();

    for (final entry in existing) {
      if (!desiredIds.contains(entry.id)) {
        await _writer.deleteWorkoutExercise(
          planId: planId,
          workoutId: workoutId,
          entryId: entry.id,
        );
      }
    }

    for (var index = 0; index < drafts.length; index++) {
      final draft = drafts[index];
      final position = index + 1;
      if (draft.id == null) {
        await _writer.createWorkoutExercise(
          planId: planId,
          workoutId: workoutId,
          position: position,
          exercise: draft,
        );
      } else {
        await _writer.updateWorkoutExercise(
          planId: planId,
          workoutId: workoutId,
          entryId: draft.id!,
          position: position,
          exercise: draft,
        );
      }
    }
  }
}

@Riverpod(keepAlive: true)
TrainingPlanEditorRepository trainingPlanEditorRepository(
  TrainingPlanEditorRepositoryRef ref,
) => TrainingPlanEditorRepository(
  ref.watch(trainingRepositoryProvider),
  ref.watch(trainingMutationRepositoryProvider),
);
