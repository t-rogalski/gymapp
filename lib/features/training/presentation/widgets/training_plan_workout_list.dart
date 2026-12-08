import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../auth/presentation/providers/auth_provider.dart';
import '../../domain/training_models.dart';
import '../providers/training_provider.dart';
import '../../../volume/presentation/widgets/volume_section.dart';
import 'plan_form_section.dart';
import 'plan_overview_header.dart';
import 'plan_week_strip.dart';
import 'workout_order_editor.dart';

class TrainingPlanWorkoutList extends ConsumerWidget {
  const TrainingPlanWorkoutList({
    required this.planId,
    required this.plan,
    required this.workouts,
    required this.isSavingOrder,
    required this.onReorder,
    super.key,
  });

  final int planId;
  final TrainingPlanModel plan;
  final List<TrainingWorkoutModel> workouts;
  final bool isSavingOrder;
  final ReorderCallback onReorder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final planWorkouts = ref.watch(planWorkoutsProvider(planId));
    final catalog = ref.watch(exerciseCatalogProvider);

    return planWorkouts.when(
      loading: _loading,
      error: (error, _) =>
          Center(child: Text('Nie udało się pobrać treningów: $error')),
      data: (_) => catalog.when(
        loading: _loading,
        error: (error, _) =>
            Center(child: Text('Nie udało się pobrać ćwiczeń: $error')),
        data: (exercises) => WorkoutOrderEditor(
          planId: planId,
          workouts: workouts,
          exercisesById: {
            for (final exercise in exercises) exercise.id: exercise,
          },
          header: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PlanOverviewHeader(
                plan: plan,
                goal: ref.watch(authNotifierProvider).valueOrNull?.goal,
              ),
              if (plan.recommendedSchedule case final schedule?) ...[
                const SizedBox(height: 14),
                Card(
                  margin: EdgeInsets.zero,
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: PlanWeekStrip(schedule: schedule),
                  ),
                ),
              ],
              const SizedBox(height: 24),
              const PlanFormSectionHeader(
                title: 'Treningi',
                subtitle:
                    'Dotknij, aby zobaczyć ćwiczenia. Przytrzymaj ⠿, '
                    'aby zmienić kolejność.',
              ),
            ],
          ),
          onReorder: isSavingOrder ? (_, _) {} : onReorder,
          footer: Padding(
            padding: const EdgeInsets.only(top: 12),
            child: VolumeSection(planId: planId),
          ),
        ),
      ),
    );
  }

  Widget _loading() => const Center(child: CircularProgressIndicator());
}
