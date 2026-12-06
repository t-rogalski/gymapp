import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../training/domain/rep_target.dart';
import '../../domain/generated_plan.dart';
import '../movement_pattern_labels.dart';
import 'score_badge.dart';
import 'slot_role_badge.dart';
import 'slot_alternative_tile.dart';

/// One generated slot: pattern, selected exercise, score and swap options.
class GeneratedExerciseSlotCard extends StatefulWidget {
  const GeneratedExerciseSlotCard({
    required this.slot,
    required this.position,
    required this.onSelect,
    super.key,
  });

  final ExerciseSlot slot;
  final int position;
  final ValueChanged<ScoredExercise> onSelect;

  @override
  State<GeneratedExerciseSlotCard> createState() =>
      _GeneratedExerciseSlotCardState();
}

class _GeneratedExerciseSlotCardState extends State<GeneratedExerciseSlotCard> {
  bool _showAlternatives = false;

  void _select(ScoredExercise alternative) {
    widget.onSelect(alternative);
    setState(() => _showAlternatives = false);
  }

  @override
  Widget build(BuildContext context) {
    final slot = widget.slot;
    final selected = slot.selectedExercise;
    final prescription = slot.prescription;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
      decoration: BoxDecoration(
        color: AppColors.warmWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.creamDark),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _OrderBadge(position: widget.position),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          movementPatternLabel(
                            slot.movementPattern,
                          ).toUpperCase(),
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                        SlotRoleBadge(role: slot.role),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      selected?.exercise.name ?? 'Brak ćwiczeń w bazie',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: selected == null
                            ? AppColors.textMuted
                            : AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      selected == null
                          ? 'Uzupełnij bazę ćwiczeń dla tego wzorca, '
                                'aby zapisać plan.'
                          : '${prescription.sets} serie · '
                                '${_target()}'
                                ' · przerwa ${prescription.restSeconds} s',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              if (selected != null)
                ScoreBadge(score: selected.score)
              else
                const Icon(
                  Icons.info_outline,
                  size: 20,
                  color: AppColors.blushDark,
                ),
            ],
          ),
          if (selected != null) _swapToggle(slot.alternatives.length),
          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            alignment: Alignment.topCenter,
            child: _showAlternatives
                ? Column(
                    children: [
                      for (final alternative in slot.alternatives)
                        SlotAlternativeTile(
                          alternative: alternative,
                          onTap: () => _select(alternative),
                        ),
                    ],
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }

  String _target() {
    final p = widget.slot.prescription;
    final rirOnly = widget.slot.isRirOnly;
    final target = repTargetLabel(
      repMin: rirOnly ? null : p.repsMin,
      repMax: rirOnly ? null : p.repsMax,
      rir: p.rir,
      unit: '',
    ).trim();
    return rirOnly || p.rir == null ? target : '$target · RIR ${p.rir}';
  }

  Widget _swapToggle(int count) => Padding(
    padding: const EdgeInsets.only(left: 40, top: 4),
    child: count == 0
        ? const Text(
            'Brak alternatyw dla tego wzorca',
            style: TextStyle(fontSize: 12, color: AppColors.textMuted),
          )
        : TextButton.icon(
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: const Size(0, 32),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              foregroundColor: AppColors.sageDark,
            ),
            onPressed: () =>
                setState(() => _showAlternatives = !_showAlternatives),
            icon: Icon(
              _showAlternatives ? Icons.expand_less : Icons.swap_horiz_rounded,
              size: 18,
            ),
            label: Text(
              _showAlternatives ? 'Ukryj alternatywy' : 'Zamień ($count)',
            ),
          ),
  );
}

class _OrderBadge extends StatelessWidget {
  const _OrderBadge({required this.position});

  final int position;

  @override
  Widget build(BuildContext context) => Container(
    width: 28,
    height: 28,
    alignment: Alignment.center,
    decoration: const BoxDecoration(
      color: AppColors.creamDark,
      shape: BoxShape.circle,
    ),
    child: Text(
      '$position',
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w700,
        color: AppColors.textSecondary,
      ),
    ),
  );
}
