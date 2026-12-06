import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/exercise_label_mapper.dart';
import '../../domain/exercise_model.dart';
import '../../domain/workout_plan_model.dart';

class PlanDayTile extends StatelessWidget {
  const PlanDayTile({required this.day, super.key});

  final WorkoutDay day;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppColors.warmWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.creamDark),
      ),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 16),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        leading: day.isCompleted
            ? const Icon(Icons.check_circle, color: AppColors.sageMid, size: 20)
            : Text(
                '${day.dayNumber}',
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.textMuted,
                ),
              ),
        title: Text(
          day.label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        subtitle: Text(
          '${day.exercises.length} ćwiczeń',
          style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
        ),
        children: day.exercises
            .map((planned) => PlanExerciseTile(planned: planned))
            .toList(),
      ),
    );
  }
}

class PlanExerciseTile extends StatelessWidget {
  const PlanExerciseTile({required this.planned, super.key});

  final PlannedExercise planned;

  @override
  Widget build(BuildContext context) {
    final exercise = planned.exercise;
    final primaryMuscle = exercise.primaryMuscles.isEmpty
        ? '—'
        : ExerciseLabelMapper.muscleLabel(exercise.primaryMuscles.first);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Text(exercise.emojiIcon, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  exercise.name,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Text(
                      '${planned.sets}×${planned.reps}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    if (planned.rir != null) ...[
                      const Text(
                        ' • ',
                        style: TextStyle(color: AppColors.textMuted),
                      ),
                      Text(
                        'RIR ${planned.rir}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          _Badge(
            label: _patternLabel(exercise.movementPattern),
            background: AppColors.creamDark,
            foreground: AppColors.textMuted,
          ),
          const SizedBox(width: 4),
          _Badge(
            label: primaryMuscle,
            background: AppColors.sage.withValues(alpha: 0.15),
            foreground: AppColors.sageDark,
          ),
        ],
      ),
    );
  }

  String _patternLabel(MovementPattern pattern) {
    switch (pattern) {
      case MovementPattern.horizontalPush:
        return 'H. Push';
      case MovementPattern.horizontalPull:
        return 'H. Pull';
      case MovementPattern.verticalPush:
        return 'V. Push';
      case MovementPattern.verticalPull:
        return 'V. Pull';
      case MovementPattern.squat:
        return 'Squat';
      case MovementPattern.hinge:
        return 'Hinge';
      case MovementPattern.core:
        return 'Core';
      case MovementPattern.carry:
        return 'Carry';
      case MovementPattern.isolation:
        return 'Isolation';
    }
  }
}

class _Badge extends StatelessWidget {
  const _Badge({
    required this.label,
    required this.background,
    required this.foreground,
  });

  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(label, style: TextStyle(fontSize: 9, color: foreground)),
    );
  }
}
