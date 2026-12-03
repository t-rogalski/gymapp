import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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
    final workouts = ref.watch(planWorkoutsProvider(planId));
    final entries = ref.watch(workoutExercisesProvider(planId, workoutId));
    final catalog = ref.watch(exerciseCatalogProvider);
    final workout = workouts.valueOrNull?.firstWhereOrNull(
      (item) => item.id == workoutId,
    );

    return Scaffold(
      appBar: AppBar(title: Text(workout?.name ?? 'Trening')),
      body: workouts.when(
        loading: _loading,
        error: (error, _) => _error('Nie udało się pobrać treningu: $error'),
        data: (items) {
          if (workout == null) {
            return _error('Nie znaleziono treningu');
          }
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
                if (orderedEntries.isEmpty) return _empty(context);
                return WorkoutSessionFlow(
                  key: ValueKey(workout.id),
                  workout: workout,
                  exercises: orderedEntries,
                  exerciseNames: {
                    for (final exercise in exercises)
                      exercise.id: exercise.name,
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }

  Widget _loading() => const Center(child: CircularProgressIndicator());

  Widget _error(String message) => Center(child: Text(message));

  Widget _empty(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.fitness_center_outlined, size: 40),
          const SizedBox(height: 12),
          const Text('Ten trening nie ma jeszcze ćwiczeń.'),
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Wróć do planu'),
          ),
        ],
      ),
    ),
  );
}
