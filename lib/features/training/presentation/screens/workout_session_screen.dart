import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/training_repository.dart';
import '../../domain/training_models.dart';
import '../providers/training_provider.dart';
import '../widgets/workout_session_flow.dart';

class WorkoutSessionScreen extends ConsumerWidget {
  const WorkoutSessionScreen({
    required this.planId,
    required this.workoutId,
    super.key,
  });

  final int planId;
  final int workoutId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(startedWorkoutSessionProvider(planId, workoutId), (_, next) {
      if (next.hasValue) {
        ref
          ..invalidate(trainingPlansProvider)
          ..invalidate(activePlanProgressProvider);
      }
    });
    final session = ref.watch(startedWorkoutSessionProvider(planId, workoutId));

    return Scaffold(
      appBar: AppBar(
        title: Text(
          session.valueOrNull == null
              ? 'Trening'
              : 'Tydzień ${session.valueOrNull!.weekNumber} · Trening',
        ),
      ),
      body: session.when(
        loading: _loading,
        error: (error, _) =>
            _error(context, 'Nie udało się rozpocząć treningu: $error'),
        data: (startedSession) => _WorkoutSessionContent(
          planId: planId,
          workoutId: workoutId,
          session: startedSession,
        ),
      ),
    );
  }

  Widget _loading() => const Center(child: CircularProgressIndicator());

  Widget _error(BuildContext context, String message) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message, textAlign: TextAlign.center),
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Wróć'),
          ),
        ],
      ),
    ),
  );
}

class _WorkoutSessionContent extends ConsumerWidget {
  const _WorkoutSessionContent({
    required this.planId,
    required this.workoutId,
    required this.session,
  });

  final int planId;
  final int workoutId;
  final StartedWorkoutSessionModel session;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workouts = ref.watch(planWorkoutsProvider(planId));
    final entries = ref.watch(
      prescribedWorkoutExercisesProvider(planId, workoutId, session.weekNumber),
    );
    final catalog = ref.watch(exerciseCatalogProvider);
    final workout = workouts.valueOrNull?.firstWhereOrNull(
      (item) => item.id == workoutId,
    );

    return workouts.when(
      loading: _loading,
      error: (error, _) => _error('Nie udało się pobrać treningu: $error'),
      data: (_) {
        if (workout == null) return _error('Nie znaleziono treningu');
        return entries.when(
          loading: _loading,
          error: (error, _) => _error('Nie udało się pobrać ćwiczeń: $error'),
          data: (exerciseEntries) => catalog.when(
            loading: _loading,
            error: (error, _) =>
                _error('Nie udało się pobrać nazw ćwiczeń: $error'),
            data: (exercises) {
              final orderedEntries = [...exerciseEntries]
                ..sort((a, b) => a.position.compareTo(b.position));
              if (orderedEntries.isEmpty) {
                return _error('Ten trening nie ma jeszcze ćwiczeń.');
              }
              return WorkoutSessionFlow(
                key: ValueKey(Object.hash(workout.id, session.weekNumber)),
                workout: workout,
                weekNumber: session.weekNumber,
                exercises: orderedEntries,
                exerciseNames: {
                  for (final exercise in exercises) exercise.id: exercise.name,
                },
                onFinish: () async {
                  await ref
                      .read(trainingRepositoryProvider)
                      .finishWorkoutSession(
                        planId: planId,
                        workoutId: workoutId,
                        sessionId: session.sessionId,
                      );
                  ref.invalidate(activePlanProgressProvider);
                },
              );
            },
          ),
        );
      },
    );
  }

  Widget _loading() => const Center(child: CircularProgressIndicator());

  Widget _error(String message) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Text(message, textAlign: TextAlign.center),
    ),
  );
}
