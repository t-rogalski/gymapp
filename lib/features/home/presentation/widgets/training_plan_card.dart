import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../training/domain/training_models.dart';
import '../../domain/workout_plan_model.dart';

class TrainingPlanCard extends StatelessWidget {
  const TrainingPlanCard({required this.plan, super.key});

  final TrainingPlanModel plan;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: AppColors.sage,
          child: Icon(Icons.fitness_center, color: AppColors.sageDark),
        ),
        title: Text(plan.name, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(
          '${plan.daysPerWeek} treningów w tygodniu · '
          '${plan.mesocycleWeeks} tygodni',
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.push('/training-plans/${plan.id}'),
      ),
    );
  }
}

class GeneratedPlanCard extends StatelessWidget {
  const GeneratedPlanCard({required this.plan, super.key});

  final WorkoutPlanModel plan;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: AppColors.sky,
          child: Icon(Icons.auto_awesome_outlined, color: AppColors.textPrimary),
        ),
        title: Text(plan.name, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text('${plan.daysPerWeek} treningów w tygodniu · generator'),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.push('/plan/${plan.id}'),
      ),
    );
  }
}
