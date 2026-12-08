import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/training_models.dart';

const _levelLabels = {
  'beginner': 'Początkujący',
  'intermediate': 'Średniozaawansowany',
  'advanced': 'Zaawansowany',
};

const _goalLabels = {'hypertrophy': 'Hipertrofia', 'strength': 'Siła'};

/// Plan level label; old plans without one count as intermediate (backend
/// default).
String planLevelLabel(String level) =>
    _levelLabels[level] ?? _levelLabels['intermediate']!;

/// Hero card at the top of the plan view: status tags, the goal and level
/// chips (they pick the volume targets) and key numbers.
class PlanOverviewHeader extends StatelessWidget {
  const PlanOverviewHeader({required this.plan, this.goal, super.key});

  final TrainingPlanModel plan;

  /// The user's goal (plans do not store one); hidden when unknown.
  final String? goal;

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
              if (_goalLabels[goal] case final goalLabel?)
                _Tag(goalLabel, icon: Icons.flag_rounded),
              _Tag(
                planLevelLabel(plan.experienceLevel),
                icon: Icons.signal_cellular_alt_rounded,
              ),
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
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.warmWhite,
            ),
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
