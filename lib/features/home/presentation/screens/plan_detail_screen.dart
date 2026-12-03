import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../providers/workout_provider.dart';
import '../widgets/plan_day_tile.dart';

class PlanDetailScreen extends ConsumerWidget {
  const PlanDetailScreen({super.key, required this.planId});

  final String planId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plans = ref.watch(workoutPlansNotifierProvider);
    final plan = plans.where((item) => item.id == planId).firstOrNull;

    if (plan == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Plan')),
        body: const Center(child: Text('Plan nie znaleziony')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(plan.name),
        actions: [
          if (!plan.isActive)
            TextButton(
              onPressed: () => ref
                  .read(workoutPlansNotifierProvider.notifier)
                  .setActive(plan.id),
              child: const Text(
                'Ustaw aktywny',
                style: TextStyle(color: AppColors.sageDark),
              ),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(plan.emoji, style: const TextStyle(fontSize: 48)),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        plan.name,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        plan.description,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                _InfoChip(
                  label: _difficultyLabel(plan.difficulty),
                  color: _difficultyColor(plan.difficulty),
                ),
                const SizedBox(width: 8),
                _InfoChip(
                  label: '${plan.daysPerWeek} dni/tydzień',
                  color: AppColors.sky,
                ),
                if (plan.isGenerated) ...[
                  const SizedBox(width: 8),
                  const _InfoChip(
                    label: 'Wygenerowany',
                    color: AppColors.lavender,
                  ),
                ],
              ],
            ),
            const SizedBox(height: 24),
            ...plan.days.map((day) => PlanDayTile(day: day)),
          ],
        ),
      ),
    );
  }

  String _difficultyLabel(String difficulty) {
    switch (difficulty) {
      case 'beginner':
        return 'Początkujący';
      case 'advanced':
        return 'Zaawansowany';
      default:
        return 'Średniozaawansowany';
    }
  }

  Color _difficultyColor(String difficulty) {
    switch (difficulty) {
      case 'beginner':
        return AppColors.sage;
      case 'advanced':
        return AppColors.blush;
      default:
        return AppColors.sky;
    }
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: color,
        ),
      ),
    );
  }
}
