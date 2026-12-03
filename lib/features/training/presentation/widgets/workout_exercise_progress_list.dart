import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class WorkoutExerciseProgressList extends StatelessWidget {
  const WorkoutExerciseProgressList({
    required this.exerciseNames,
    required this.results,
    required this.currentExerciseIndex,
    this.isResting = false,
    this.isComplete = false,
    super.key,
  });

  final List<String> exerciseNames;
  final List<List<String>> results;
  final int currentExerciseIndex;
  final bool isResting;
  final bool isComplete;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'PLAN TRENINGU',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
              ),
            ),
            Text(
              '${isComplete ? exerciseNames.length : currentExerciseIndex + 1}'
              ' / ${exerciseNames.length}',
              style: Theme.of(
                context,
              ).textTheme.labelMedium?.copyWith(color: AppColors.textMuted),
            ),
          ],
        ),
        const SizedBox(height: 10),
        for (var index = 0; index < exerciseNames.length; index++)
          _ExerciseProgressTile(
            name: exerciseNames[index],
            results: results[index],
            number: index + 1,
            isCurrent: !isComplete && index == currentExerciseIndex,
            isComplete: isComplete || index < currentExerciseIndex,
            isResting: isResting && index == currentExerciseIndex,
          ),
      ],
    );
  }
}

class _ExerciseProgressTile extends StatelessWidget {
  const _ExerciseProgressTile({
    required this.name,
    required this.results,
    required this.number,
    required this.isCurrent,
    required this.isComplete,
    required this.isResting,
  });

  final String name;
  final List<String> results;
  final int number;
  final bool isCurrent;
  final bool isComplete;
  final bool isResting;

  @override
  Widget build(BuildContext context) {
    final accent = isCurrent ? AppColors.sageDark : AppColors.textSecondary;
    final status = isComplete
        ? 'ZAKOŃCZONE'
        : isResting
        ? 'PRZERWA'
        : isCurrent
        ? 'TERAZ'
        : 'NASTĘPNE';

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isCurrent
            ? AppColors.sage.withValues(alpha: 0.16)
            : AppColors.warmWhite,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isCurrent ? AppColors.sageDark : AppColors.creamDark,
          width: isCurrent ? 1.5 : 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 15,
            backgroundColor: isComplete
                ? AppColors.sageDark
                : AppColors.creamDark,
            child: isComplete
                ? const Icon(
                    Icons.check_rounded,
                    color: AppColors.warmWhite,
                    size: 18,
                  )
                : Text(
                    '$number',
                    style: TextStyle(
                      color: isCurrent
                          ? AppColors.sageDark
                          : AppColors.textSecondary,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: isCurrent
                              ? AppColors.sageDark
                              : AppColors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Text(
                      status,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: accent,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                for (var index = 0; index < results.length; index++)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      'Seria ${index + 1} · ${results[index]}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
