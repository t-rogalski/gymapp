import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/training_models.dart';

const _levelLabels = {
  'beginner': 'Początkujący',
  'intermediate': 'Średniozaawansowany',
  'advanced': 'Zaawansowany',
};

/// Hero card at the top of the plan view: status tags and key numbers.
class PlanOverviewHeader extends StatelessWidget {
  const PlanOverviewHeader({required this.plan, super.key});

  final TrainingPlanModel plan;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.sageDark, AppColors.sageMid],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.sageDark.withValues(alpha: 0.25),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              if (plan.isActive)
                const _Tag('Aktywny', icon: Icons.bolt_rounded),
              if (plan.isGenerated)
                const _Tag('Z generatora', icon: Icons.auto_awesome_rounded),
              _Tag(_levelLabels[plan.experienceLevel] ?? plan.experienceLevel),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              _Metric(value: '${plan.daysPerWeek}', label: 'dni w tygodniu'),
              if (plan.mesocycleWeeks case final weeks?) ...[
                _divider(),
                _Metric(value: '$weeks', label: 'tygodni cyklu'),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _divider() => Container(
    width: 1,
    height: 34,
    margin: const EdgeInsets.symmetric(horizontal: 14),
    color: AppColors.warmWhite.withValues(alpha: 0.3),
  );
}

class _Tag extends StatelessWidget {
  const _Tag(this.label, {this.icon});

  final String label;
  final IconData? icon;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      color: AppColors.warmWhite.withValues(alpha: 0.2),
      borderRadius: BorderRadius.circular(99),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 14, color: AppColors.warmWhite),
          const SizedBox(width: 4),
        ],
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppColors.warmWhite,
          ),
        ),
      ],
    ),
  );
}

class _Metric extends StatelessWidget {
  const _Metric({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        value,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w800,
          color: AppColors.warmWhite,
          height: 1.1,
        ),
      ),
      Text(
        label,
        style: TextStyle(
          fontSize: 12,
          color: AppColors.warmWhite.withValues(alpha: 0.85),
        ),
      ),
    ],
  );
}
