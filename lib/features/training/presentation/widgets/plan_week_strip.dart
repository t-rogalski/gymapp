import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/week_days.dart';

/// Compact one-row view of the recommended week (Mon–Sun).
///
/// [schedule] has 7 entries: a workout name for a training day, null for rest.
class PlanWeekStrip extends StatelessWidget {
  const PlanWeekStrip({required this.schedule, super.key});

  final List<String?> schedule;

  @override
  Widget build(BuildContext context) {
    if (schedule.length != 7) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('TWÓJ TYDZIEŃ', style: Theme.of(context).textTheme.labelSmall),
        const SizedBox(height: 8),
        Row(
          children: [
            for (var index = 0; index < schedule.length; index++) ...[
              if (index > 0) const SizedBox(width: 4),
              Expanded(
                child: _DayCell(
                  label: weekDayShortLabel(index + 1),
                  workoutName: schedule[index],
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({required this.label, required this.workoutName});

  final String label;
  final String? workoutName;

  @override
  Widget build(BuildContext context) {
    final isRest = workoutName == null;
    return Tooltip(
      message: '$label: ${workoutName ?? 'odpoczynek'}',
      child: Container(
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 3),
        decoration: BoxDecoration(
          color: isRest ? AppColors.creamDark : AppColors.sageDark,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: isRest
                    ? AppColors.textMuted
                    : AppColors.warmWhite.withValues(alpha: 0.8),
              ),
            ),
            const SizedBox(height: 2),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                workoutName ?? '—',
                maxLines: 1,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: isRest ? AppColors.textMuted : AppColors.warmWhite,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
