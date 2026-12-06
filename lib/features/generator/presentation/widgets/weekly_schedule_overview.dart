import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/schedule_day.dart';
import 'schedule_day_tile.dart';

/// "Rekomendowany tydzień" card: 7 day tiles with training vs rest days.
class WeeklyScheduleOverview extends StatelessWidget {
  const WeeklyScheduleOverview({
    required this.schedule,
    required this.splitName,
    super.key,
  });

  final List<ScheduleDay> schedule;
  final String splitName;

  @override
  Widget build(BuildContext context) {
    if (schedule.isEmpty) return const SizedBox.shrink();
    final trainingCount = schedule.where((day) => !day.isRest).length;
    final restCount = schedule.length - trainingCount;
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'REKOMENDOWANY TYDZIEŃ',
              style: Theme.of(context).textTheme.labelSmall,
            ),
            const SizedBox(height: 4),
            Text(
              splitName.isEmpty ? 'Twój tydzień treningowy' : splitName,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 2),
            Text(
              '$trainingCount ${_trainingLabel(trainingCount)} · '
              '$restCount ${_restLabel(restCount)} regeneracji',
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 14),
            LayoutBuilder(
              builder: (context, constraints) {
                const gap = 8.0;
                final columns =
                    constraints.maxWidth >=
                        7 * ScheduleDayTile.minWidth + 6 * gap
                    ? 7
                    : 4;
                final tileWidth =
                    (constraints.maxWidth - (columns - 1) * gap) / columns;
                return Wrap(
                  spacing: gap,
                  runSpacing: gap,
                  children: [
                    for (final day in schedule)
                      ScheduleDayTile(day: day, width: tileWidth),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  static String _trainingLabel(int count) => switch (count) {
    1 => 'trening',
    >= 2 && <= 4 => 'treningi',
    _ => 'treningów',
  };

  static String _restLabel(int count) => count == 1 ? 'dzień' : 'dni';
}
