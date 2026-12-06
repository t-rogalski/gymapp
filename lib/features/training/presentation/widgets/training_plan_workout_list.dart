import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/training_models.dart';
import '../providers/training_provider.dart';
import '../../../volume/presentation/widgets/volume_section.dart';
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
              Text(
                '${plan.daysPerWeek} dni w tygodniu',
                style: const TextStyle(color: AppColors.textSecondary),
              ),
              if (plan.recommendedSchedule case final schedule?) ...[
                const SizedBox(height: 12),
                PlanWeekStrip(schedule: schedule),
              ],
              const SizedBox(height: 16),
              Text(
                'Przytrzymaj uchwyt po lewej stronie, aby zmienić kolejność.',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
              ),
            ],
          ),
          onReorder: isSavingOrder ? (_, _) {} : onReorder,
          footer: VolumeSection(planId: planId),
        ),
      ),
    );
  }

  Widget _loading() => const Center(child: CircularProgressIndicator());
}
