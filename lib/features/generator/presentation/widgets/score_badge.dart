import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Compact pill with an exercise match score (0.00–100.00).
class ScoreBadge extends StatelessWidget {
  const ScoreBadge({required this.score, this.muted = false, super.key});

  final double score;
  final bool muted;

  @override
  Widget build(BuildContext context) => Tooltip(
    message: 'Dopasowanie ćwiczenia',
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: muted
            ? AppColors.creamDark
            : AppColors.sage.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
        child: Text(
          score.toStringAsFixed(2),
          style: TextStyle(
            fontSize: 12,
            color: muted ? AppColors.textSecondary : AppColors.textPrimary,
            fontWeight: FontWeight.w700,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ),
    ),
  );
}
