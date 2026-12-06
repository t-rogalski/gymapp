import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/training_models.dart';
import 'workout_detail_card.dart';

class WorkoutOrderEditor extends StatelessWidget {
  const WorkoutOrderEditor({
    required this.planId,
    required this.workouts,
    required this.exercisesById,
    required this.header,
    required this.onReorder,
    this.footer,
    super.key,
  });

  final int planId;
  final List<TrainingWorkoutModel> workouts;
  final Map<int, ExerciseCatalogModel> exercisesById;
  final Widget header;
  final ReorderCallback onReorder;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    return ReorderableListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 160),
      header: Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: header,
      ),
      footer: footer,
      itemCount: workouts.length,
      buildDefaultDragHandles: false,
      onReorderItem: onReorder,
      itemBuilder: (context, index) {
        final workout = workouts[index];
        return WorkoutDetailCard(
          key: ValueKey('reorderable-workout-${workout.id}'),
          planId: planId,
          workout: workout,
          exercisesById: exercisesById,
          dragHandle: Tooltip(
            message: 'Zmień kolejność treningu',
            child: ReorderableDragStartListener(
              key: ValueKey('workout-drag-handle-${workout.id}'),
              index: index,
              child: const Padding(
                padding: EdgeInsets.all(8),
                child: Icon(
                  Icons.drag_indicator_rounded,
                  color: AppColors.textMuted,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
