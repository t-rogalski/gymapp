import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../volume/presentation/volume_labels.dart' show muscleShortLabel;
import '../../domain/workout_summary.dart';

const _muscleColors = [AppColors.sky, AppColors.lavender, AppColors.blushLight];

/// Dark rounded square with the workout's day number.
class WorkoutDayBadge extends StatelessWidget {
  const WorkoutDayBadge({required this.dayOrder, super.key});

  final int dayOrder;

  @override
  Widget build(BuildContext context) => Container(
    width: 44,
    height: 44,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: AppColors.sageDark,
      borderRadius: BorderRadius.circular(13),
    ),
    child: Text(
      '$dayOrder',
      style: const TextStyle(
        color: AppColors.warmWhite,
        fontSize: 18,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}

/// Workout name, stats (exercises, sets, time) and main muscle pills.
class WorkoutHeadline extends StatelessWidget {
  const WorkoutHeadline({
    required this.name,
    required this.summary,
    required this.hasError,
    super.key,
  });

  final String name;
  final WorkoutSummary? summary;
  final bool hasError;

  @override
  Widget build(BuildContext context) {
    final summary = this.summary;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          name,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 6),
        if (summary == null)
          Text(
            hasError ? 'Nie udało się pobrać ćwiczeń' : 'Ładowanie…',
            style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
          )
        else ...[
          Wrap(
            spacing: 12,
            runSpacing: 4,
            children: [
              _Stat(
                Icons.fitness_center_rounded,
                exercisesLabel(summary.exerciseCount),
              ),
              _Stat(Icons.layers_outlined, setsLabel(summary.setCount)),
              if (summary.minutes > 0)
                _Stat(Icons.schedule_rounded, '~${summary.minutes} min'),
            ],
          ),
          if (summary.topMuscles.isNotEmpty) ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (var i = 0; i < summary.topMuscles.length; i++)
                  _MusclePill(summary.topMuscles[i], _muscleColors[i]),
              ],
            ),
          ],
        ],
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.icon, this.label);

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 14, color: AppColors.textSecondary),
      const SizedBox(width: 4),
      Text(
        label,
        style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
      ),
    ],
  );
}

class _MusclePill extends StatelessWidget {
  const _MusclePill(this.muscle, this.color);

  final String muscle;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.6),
      borderRadius: BorderRadius.circular(99),
    ),
    child: Text(
      muscleShortLabel(muscle),
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
    ),
  );
}
