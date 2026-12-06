import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/generated_plan.dart';
import 'generated_exercise_slot_card.dart';

/// Collapsible training session ("Dzień 1 — Upper A") with its slots.
class TrainingDayCard extends StatelessWidget {
  const TrainingDayCard({required this.day, required this.onSelect, super.key});

  final TrainingDay day;
  final void Function(int slotIndex, ScoredExercise exercise) onSelect;

  @override
  Widget build(BuildContext context) {
    final missing = day.slots
        .where((slot) => slot.selectedExercise == null)
        .length;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        initiallyExpanded: true,
        shape: const Border(),
        collapsedShape: const Border(),
        tilePadding: const EdgeInsets.fromLTRB(16, 6, 12, 6),
        childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 4),
        title: Text(
          'Dzień ${day.dayNumber} — ${day.name}',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              if (day.weekDay != null)
                _Chip(
                  label: weekDayShortLabel(day.weekDay!),
                  color: AppColors.sage.withValues(alpha: 0.35),
                ),
              _Chip(
                label: '${day.slots.length} ćwiczeń',
                color: AppColors.creamDark,
              ),
              if (missing > 0)
                _Chip(
                  label: 'Brakuje: $missing',
                  color: AppColors.blushLight,
                  textColor: AppColors.blushDark,
                ),
            ],
          ),
        ),
        children: [
          for (var index = 0; index < day.slots.length; index++)
            GeneratedExerciseSlotCard(
              key: ValueKey('${day.dayNumber}-$index'),
              slot: day.slots[index],
              position: day.slots[index].order > 0
                  ? day.slots[index].order
                  : index + 1,
              onSelect: (exercise) => onSelect(index, exercise),
            ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.label,
    required this.color,
    this.textColor = AppColors.textSecondary,
  });

  final String label;
  final Color color;
  final Color textColor;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    ),
  );
}
