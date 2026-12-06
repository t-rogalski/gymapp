import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/rep_target.dart';
import '../../domain/training_models.dart';

/// One exercise inside an expanded workout card of the plan view:
/// position, name, and the prescription as "3 × 8–12" with RIR and rest.
class WorkoutExerciseRow extends StatelessWidget {
  const WorkoutExerciseRow({
    required this.position,
    required this.name,
    required this.item,
    super.key,
  });

  final int position;
  final String name;
  final WorkoutExerciseModel item;

  String get _target {
    final timed = item.loadingScheme == ExerciseLoadingScheme.time;
    final label = repTargetLabel(
      repMin: item.repMin,
      repMax: item.repMax,
      rir: item.targetRir,
      unit: timed ? 's' : '',
    ).trim();
    return '${item.targetSets} × $label';
  }

  @override
  Widget build(BuildContext context) {
    final details = [
      if (item.targetRir != null && item.repMin != null)
        'RIR ${item.targetRir}',
      'przerwa ${item.restSeconds} s',
    ].join(' · ');
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            width: 26,
            height: 26,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.sage.withValues(alpha: 0.3),
              shape: BoxShape.circle,
            ),
            child: Text(
              '$position',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.sageDark,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  details,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.cream,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.creamDark),
            ),
            child: Text(
              _target,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
                fontFeatures: [FontFeature.tabularFigures()],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
