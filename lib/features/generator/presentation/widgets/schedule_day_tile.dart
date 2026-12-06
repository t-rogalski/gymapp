import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/schedule_day.dart';

/// Single day of the recommended week: accented training day or muted rest.
class ScheduleDayTile extends StatelessWidget {
  const ScheduleDayTile({required this.day, required this.width, super.key});

  /// Narrowest width at which the full label still reads comfortably.
  static const minWidth = 76.0;

  final ScheduleDay day;
  final double width;

  @override
  Widget build(BuildContext context) {
    final isRest = day.isRest;
    final foreground = isRest ? AppColors.textMuted : AppColors.warmWhite;
    return Semantics(
      label:
          '${weekDayShortLabel(day.dayOfWeek)}: '
          '${isRest ? 'odpoczynek' : day.workoutName}',
      child: Container(
        width: width,
        padding: const EdgeInsets.fromLTRB(8, 10, 8, 10),
        decoration: BoxDecoration(
          color: isRest ? AppColors.cream : AppColors.sageDark,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isRest ? AppColors.creamDark : AppColors.sageDark,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              weekDayShortLabel(day.dayOfWeek).toUpperCase(),
              style: TextStyle(
                fontSize: 11,
                letterSpacing: 0.8,
                fontWeight: FontWeight.w600,
                color: isRest
                    ? AppColors.textMuted
                    : AppColors.warmWhite.withValues(alpha: 0.8),
              ),
            ),
            const SizedBox(height: 8),
            Icon(
              isRest ? Icons.bedtime_outlined : Icons.fitness_center,
              size: 18,
              color: foreground,
            ),
            const SizedBox(height: 8),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                isRest ? 'Odpoczynek' : day.workoutName ?? 'Trening',
                maxLines: 1,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: isRest ? FontWeight.w500 : FontWeight.w700,
                  color: isRest ? AppColors.textSecondary : AppColors.warmWhite,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
