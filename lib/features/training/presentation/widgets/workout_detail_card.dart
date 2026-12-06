import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/training_models.dart';
import '../../domain/workout_summary.dart';
import '../providers/training_provider.dart';
import 'workout_card_parts.dart';
import 'workout_exercise_row.dart';

/// Workout in the plan view: header with stats and main muscles that
/// expands into the list of exercises.
class WorkoutDetailCard extends ConsumerStatefulWidget {
  const WorkoutDetailCard({
    required this.planId,
    required this.workout,
    required this.exercisesById,
    this.dragHandle,
    super.key,
  });

  final int planId;
  final TrainingWorkoutModel workout;
  final Map<int, ExerciseCatalogModel> exercisesById;
  final Widget? dragHandle;

  @override
  ConsumerState<WorkoutDetailCard> createState() => _WorkoutDetailCardState();
}

class _WorkoutDetailCardState extends ConsumerState<WorkoutDetailCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final entries = ref.watch(
      workoutExercisesProvider(widget.planId, widget.workout.id),
    );
    final items = entries.valueOrNull;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 14, 6, 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  WorkoutDayBadge(dayOrder: widget.workout.dayOrder),
                  const SizedBox(width: 12),
                  Expanded(
                    child: WorkoutHeadline(
                      name: widget.workout.name,
                      summary: items == null
                          ? null
                          : WorkoutSummary.of(items, widget.exercisesById),
                      hasError: entries.hasError,
                    ),
                  ),
                  ?widget.dragHandle,
                  AnimatedRotation(
                    turns: _expanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: const Padding(
                      padding: EdgeInsets.all(8),
                      child: Icon(
                        Icons.expand_more_rounded,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            alignment: Alignment.topCenter,
            child: _expanded && items != null
                ? _exerciseList(items)
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }

  Widget _exerciseList(List<WorkoutExerciseModel> items) => Container(
    width: double.infinity,
    decoration: const BoxDecoration(
      border: Border(top: BorderSide(color: AppColors.creamDark)),
    ),
    padding: const EdgeInsets.fromLTRB(14, 4, 14, 8),
    child: items.isEmpty
        ? const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Text(
              'Ten trening nie ma jeszcze ćwiczeń.',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          )
        : Column(
            children: [
              for (var i = 0; i < items.length; i++) ...[
                if (i > 0) const Divider(height: 1, color: AppColors.creamDark),
                WorkoutExerciseRow(
                  position: i + 1,
                  name:
                      widget.exercisesById[items[i].exerciseId]?.name ??
                      'Ćwiczenie ${items[i].exerciseId}',
                  item: items[i],
                ),
              ],
            ],
          ),
  );
}
