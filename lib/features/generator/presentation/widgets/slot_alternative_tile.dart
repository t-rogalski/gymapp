import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/generated_plan.dart';
import 'score_badge.dart';

/// Tappable alternative recommendation that swaps into the slot.
class SlotAlternativeTile extends StatelessWidget {
  const SlotAlternativeTile({
    required this.alternative,
    required this.onTap,
    super.key,
  });

  final ScoredExercise alternative;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 8),
    child: Material(
      color: AppColors.cream,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 10, 10),
          child: Row(
            children: [
              const Icon(
                Icons.swap_horiz_rounded,
                size: 18,
                color: AppColors.sageDark,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  alternative.exercise.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ScoreBadge(score: alternative.score, muted: true),
            ],
          ),
        ),
      ),
    ),
  );
}
