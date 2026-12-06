import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/generated_plan.dart';

class GeneratedExerciseSlotCard extends StatelessWidget {
  const GeneratedExerciseSlotCard({
    required this.slot,
    required this.onSelect,
    super.key,
  });

  final ExerciseSlot slot;
  final ValueChanged<ScoredExercise> onSelect;

  static const _patternLabels = {
    'horizontal_push': 'Wyciskanie poziome',
    'horizontal_pull': 'Przyciąganie poziome',
    'vertical_push': 'Wyciskanie pionowe',
    'vertical_pull': 'Przyciąganie pionowe',
    'hinge': 'Zawias biodrowy',
    'squat': 'Przysiad',
    'core': 'Core',
  };

  @override
  Widget build(BuildContext context) {
    final selected = slot.selectedExercise;
    return Card(
      margin: const EdgeInsets.fromLTRB(12, 4, 12, 8),
      child: ExpansionTile(
        title: Row(
          children: [
            Expanded(
              child: Text(
                selected?.exercise.name ?? 'Brak dostępnych ćwiczeń',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (selected != null) _ScoreBadge(score: selected.score),
          ],
        ),
        subtitle: Text(
          _patternLabels[slot.movementPattern] ?? slot.movementPattern,
        ),
        children: [
          if (slot.alternatives.isEmpty)
            const ListTile(
              dense: true,
              title: Text('Brak alternatywnych ćwiczeń'),
            )
          else
            for (final alternative in slot.alternatives)
              ListTile(
                dense: true,
                title: Text(alternative.exercise.name),
                trailing: _ScoreBadge(score: alternative.score),
                onTap: () => onSelect(alternative),
              ),
        ],
      ),
    );
  }
}

class _ScoreBadge extends StatelessWidget {
  const _ScoreBadge({required this.score});

  final double score;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: AppColors.sage.withValues(alpha: 0.35),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      child: Text(
        score.toStringAsFixed(2),
        style: const TextStyle(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
  );
}
