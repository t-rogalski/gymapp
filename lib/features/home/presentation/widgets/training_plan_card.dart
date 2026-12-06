import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../training/data/training_repository.dart';
import '../../../training/domain/training_models.dart';
import '../../../training/presentation/providers/training_provider.dart';
import '../../domain/workout_plan_model.dart';

class TrainingPlanCard extends ConsumerWidget {
  const TrainingPlanCard({required this.plan, super.key});

  final TrainingPlanModel plan;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Card(
    margin: const EdgeInsets.only(bottom: 10),
    child: Column(
      children: [
        ListTile(
          leading: _planIcon(),
          title: Text(plan.name, maxLines: 1, overflow: TextOverflow.ellipsis),
          subtitle: Text('${plan.daysPerWeek} treningów w tygodniu'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.push('/training-plans/${plan.id}'),
        ),
        if (plan.isActive)
          const Padding(
            padding: EdgeInsets.only(left: 16, right: 16, bottom: 12),
            child: Row(
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.sageDark,
                    shape: BoxShape.circle,
                  ),
                  child: SizedBox(width: 8, height: 8),
                ),
                SizedBox(width: 8),
                Text(
                  'Aktywny',
                  style: TextStyle(
                    color: AppColors.sageDark,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          )
        else
          _activateAction(context, ref),
      ],
    ),
  );

  Widget _planIcon() {
    final avatar = CircleAvatar(
      backgroundColor: plan.isGenerated ? AppColors.sky : AppColors.sage,
      child: Icon(
        plan.isGenerated ? Icons.smart_toy_outlined : Icons.fitness_center,
        color: AppColors.sageDark,
      ),
    );
    return plan.isGenerated
        ? Tooltip(message: 'Plan wygenerowany automatycznie', child: avatar)
        : avatar;
  }

  Widget _activateAction(BuildContext context, WidgetRef ref) => Align(
    alignment: Alignment.centerRight,
    child: TextButton.icon(
      onPressed: () => _activate(context, ref),
      icon: const Icon(Icons.play_circle_outline),
      label: const Text('Ustaw jako aktywny'),
    ),
  );

  Future<void> _activate(BuildContext context, WidgetRef ref) async {
    try {
      await ref.read(trainingRepositoryProvider).activatePlan(plan.id);
      ref
        ..invalidate(trainingPlansProvider)
        ..invalidate(activePlanProgressProvider);
    } on Object catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Nie udało się aktywować planu: $error')),
      );
    }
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
          child: Icon(
            Icons.auto_awesome_outlined,
            color: AppColors.textPrimary,
          ),
        ),
        title: Text(plan.name, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text('${plan.daysPerWeek} treningów w tygodniu · generator'),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.push('/plan/${plan.id}'),
      ),
    );
  }
}
