import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:collection/collection.dart';

import '../providers/training_provider.dart';
import 'create_plan_screen.dart';

class EditTrainingPlanScreen extends ConsumerWidget {
  const EditTrainingPlanScreen({required this.planId, super.key});

  final int planId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plans = ref.watch(trainingPlansProvider);
    final workouts = ref.watch(editablePlanWorkoutsProvider(planId));

    return plans.when(
      loading: _loading,
      error: (error, _) => _error('Nie udało się pobrać planu: $error'),
      data: (items) {
        final plan = items.firstWhereOrNull((item) => item.id == planId);
        if (plan == null) return _error('Nie znaleziono planu');
        return workouts.when(
          loading: _loading,
          error: (error, _) =>
              _error('Nie udało się pobrać treningów: $error'),
          data: (items) => CreatePlanScreen(
            key: ValueKey(Object.hash(plan.hashCode, items.hashCode)),
            initialPlan: plan,
            initialWorkouts: items,
          ),
        );
      },
    );
  }

  Widget _loading() => Scaffold(
    appBar: AppBar(title: const Text('Edytuj plan treningowy')),
    body: Center(child: CircularProgressIndicator()),
  );

  Widget _error(String message) => Scaffold(
    appBar: AppBar(title: const Text('Edytuj plan treningowy')),
    body: Center(child: Text(message)),
  );
}
