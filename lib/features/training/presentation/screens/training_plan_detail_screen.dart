import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:collection/collection.dart';
import 'package:go_router/go_router.dart';

import '../../../volume/presentation/providers/volume_provider.dart';
import '../../data/training_mutation_repository.dart';
import '../controllers/workout_order_draft.dart';
import '../providers/training_provider.dart';
import '../widgets/confirm_delete_dialog.dart';
import '../widgets/workout_order_actions.dart';
import '../widgets/workout_start_card.dart';
import '../widgets/training_plan_workout_list.dart';

class TrainingPlanDetailScreen extends ConsumerStatefulWidget {
  const TrainingPlanDetailScreen({required this.planId, super.key});

  final int planId;

  @override
  ConsumerState<TrainingPlanDetailScreen> createState() =>
      _TrainingPlanDetailScreenState();
}

class _TrainingPlanDetailScreenState
    extends ConsumerState<TrainingPlanDetailScreen> {
  int? _selectedWorkoutId;
  final _orderDraft = WorkoutOrderDraft();

  @override
  void initState() {
    super.initState();
    _orderDraft.addListener(_onOrderDraftChanged);
  }

  @override
  void dispose() {
    _orderDraft
      ..removeListener(_onOrderDraftChanged)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final plans = ref.watch(trainingPlansProvider);
    final workouts = ref.watch(planWorkoutsProvider(widget.planId));
    final fetchedWorkouts = [...?workouts.valueOrNull]
      ..sort((first, second) => first.dayOrder.compareTo(second.dayOrder));
    final workoutItems = _orderDraft.resolve(fetchedWorkouts);
    final selectedWorkout =
        workoutItems.firstWhereOrNull(
          (workout) => workout.id == _selectedWorkoutId,
        ) ??
        workoutItems.firstOrNull;

    return Scaffold(
      floatingActionButton: selectedWorkout == null
          ? null
          : _orderDraft.hasChanges
          ? WorkoutOrderActions(
              isSaving: _orderDraft.isSaving,
              onUndo: _orderDraft.undo,
              onConfirm: _confirmWorkoutOrder,
            )
          : WorkoutStartCard(
              workouts: workoutItems,
              selectedWorkout: selectedWorkout,
              onWorkoutSelected: (workout) {
                setState(() => _selectedWorkoutId = workout.id);
              },
              onStart: () => context.push(
                '/training-plans/${widget.planId}/workouts/'
                '${selectedWorkout.id}/session',
              ),
            ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      appBar: AppBar(
        title: Text(
          plans.valueOrNull
                  ?.where((plan) => plan.id == widget.planId)
                  .firstOrNull
                  ?.name ??
              'Plan treningowy',
        ),
        actions: _orderDraft.hasChanges
            ? []
            : [
                IconButton(
                  tooltip: 'Edytuj plan',
                  onPressed: () =>
                      context.push('/training-plans/${widget.planId}/edit'),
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
          final plan = items
              .where((item) => item.id == widget.planId)
              .firstOrNull;
          if (plan == null) {
            return const Center(child: Text('Nie znaleziono planu'));
          }
          return TrainingPlanWorkoutList(
            planId: widget.planId,
            plan: plan,
            workouts: workoutItems,
            isSavingOrder: _orderDraft.isSaving,
            onReorder: (oldIndex, newIndex) =>
                _orderDraft.reorder(workoutItems, oldIndex, newIndex),
          );
        },
      ),
    );
  }

  Widget _loading() => const Center(child: CircularProgressIndicator());

  Future<void> _confirmWorkoutOrder() async {
    try {
      await _orderDraft.save(
        (originalWorkouts, reordered) => ref
            .read(trainingMutationRepositoryProvider)
            .reorderWorkouts(
              planId: widget.planId,
              currentWorkouts: originalWorkouts,
              reorderedWorkouts: reordered,
            ),
      );
      if (!mounted) return;
      ref
        ..invalidate(planWorkoutsProvider(widget.planId))
        ..invalidate(planVolumeProvider(widget.planId));
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Kolejność zapisana')));
    } on Object catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Nie udało się zapisać kolejności: $error')),
      );
    }
  }

  void _onOrderDraftChanged() {
    if (mounted) setState(() {});
  }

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
      await ref
          .read(trainingMutationRepositoryProvider)
          .deletePlan(widget.planId);
      if (!context.mounted) return;
      // Leave first: invalidating while this screen still watches the
      // deleted plan would refetch its workouts (404) and flash an error.
      // Its own providers dispose once unwatched; only shared lists are
      // refreshed. The plan may have been the active one, so its progress
      // goes too, or the home "Rozpocznij trening" tile keeps pointing at it.
      final container = ProviderScope.containerOf(context, listen: false);
      context.pop();
      container
        ..invalidate(trainingPlansProvider)
        ..invalidate(activePlanProgressProvider);
    } on Object catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Nie udało się usunąć planu: $error')),
      );
    }
  }
}
