import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:collection/collection.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/training_mutation_repository.dart';
import '../../domain/training_models.dart';
import '../providers/training_provider.dart';
import '../widgets/confirm_delete_dialog.dart';

class TrainingPlanDetailScreen extends ConsumerWidget {
  const TrainingPlanDetailScreen({required this.planId, super.key});

  final int planId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plans = ref.watch(trainingPlansProvider);
    final workouts = ref.watch(planWorkoutsProvider(planId));
    final catalog = ref.watch(exerciseCatalogProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          plans.valueOrNull
                  ?.where((plan) => plan.id == planId)
                  .firstOrNull
                  ?.name ??
              'Plan treningowy',
        ),
        actions: [
          IconButton(
            tooltip: 'Edytuj plan',
            onPressed: () => context.push('/training-plans/$planId/edit'),
            icon: const Icon(Icons.edit_outlined),
          ),
          IconButton(
            tooltip: 'Usuń plan',
            onPressed: () => _deletePlan(context, ref),
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      body: plans.when(
        loading: _loading,
        error: (error, _) =>
            Center(child: Text('Nie udało się pobrać planu: $error')),
        data: (items) {
          final plan = items.where((item) => item.id == planId).firstOrNull;
          if (plan == null) {
            return const Center(child: Text('Nie znaleziono planu'));
          }
          return workouts.when(
            loading: _loading,
            error: (error, _) =>
                Center(child: Text('Nie udało się pobrać treningów: $error')),
            data: (workoutItems) => catalog.when(
              loading: _loading,
              error: (error, _) =>
                  Center(child: Text('Nie udało się pobrać ćwiczeń: $error')),
              data: (exercises) => ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Text(
                    '${plan.daysPerWeek} dni w tygodniu · '
                    '${plan.mesocycleWeeks} tygodni',
                    style: const TextStyle(color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 16),
                  ...workoutItems.map(
                    (workout) => _WorkoutDetails(
                      planId: planId,
                      workout: workout,
                      exercisesById: {
                        for (final exercise in exercises) exercise.id: exercise,
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _loading() => const Center(child: CircularProgressIndicator());

  Future<void> _deletePlan(BuildContext context, WidgetRef ref) async {
    final confirmed = await confirmDelete(
      context,
      title: 'Usunąć cały plan?',
      message:
          'Plan, wszystkie treningi i przypisane ćwiczenia zostaną usunięte.',
      confirmLabel: 'Usuń plan',
    );
    if (!confirmed || !context.mounted) return;

    try {
      await ref.read(trainingMutationRepositoryProvider).deletePlan(planId);
      if (!context.mounted) return;
      ref.invalidate(trainingPlansProvider);
      ref.invalidate(planWorkoutsProvider(planId));
      context.pop();
    } on Object catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Nie udało się usunąć planu: $error')),
      );
    }
  }
}

class _WorkoutDetails extends ConsumerWidget {
  const _WorkoutDetails({
    required this.planId,
    required this.workout,
    required this.exercisesById,
  });

  final int planId;
  final TrainingWorkoutModel workout;
  final Map<int, ExerciseCatalogModel> exercisesById;

  static const _tileShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(16)),
    side: BorderSide.none,
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entries = ref.watch(workoutExercisesProvider(planId, workout.id));
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        shape: _tileShape,
        collapsedShape: _tileShape,
        iconColor: AppColors.textPrimary,
        collapsedIconColor: AppColors.textPrimary,
        title: Text('Trening ${workout.dayOrder}: ${workout.name}'),
        subtitle: entries.when(
          data: (items) => Text('${items.length} ćwiczeń'),
          loading: () => const Text('Ładowanie ćwiczeń…'),
          error: (error, _) => const Text('Nie udało się pobrać ćwiczeń'),
        ),
        children: entries.when(
          data: (items) => items.map((item) {
            final name =
                exercisesById[item.exerciseId]?.name ??
                'Ćwiczenie ${item.exerciseId}';
            return ListTile(
              title: Text(name),
              subtitle: Text(
                '${item.targetSets} serie · ${item.repMin}–${item.repMax} powt. · '
                'RIR ${item.targetRir} · ${item.restSeconds} s przerwy',
              ),
            );
          }).toList(),
          loading: () => const [
            Padding(
              padding: EdgeInsets.all(16),
              child: CircularProgressIndicator(),
            ),
          ],
          error: (error, _) => const [
            ListTile(title: Text('Nie udało się załadować ćwiczeń')),
          ],
        ),
      ),
    );
  }
}
