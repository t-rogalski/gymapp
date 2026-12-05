import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../providers/workout_provider.dart';
import '../../../training/presentation/providers/training_provider.dart';
import 'training_plan_card.dart';

class TrainingPlansSection extends ConsumerWidget {
  const TrainingPlansSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final remotePlans = ref.watch(trainingPlansProvider);
    final generatedPlans = ref
        .watch(workoutPlansNotifierProvider)
        .where((plan) => plan.isGenerated)
        .toList();

    return remotePlans.when(
      loading: () => const Padding(
        padding: EdgeInsets.all(32),
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (error, _) => Column(
        children: [
          Text(
            'Nie udało się pobrać planów: $error',
            style: const TextStyle(color: AppColors.textSecondary),
          ),
          TextButton.icon(
            onPressed: () => ref.invalidate(trainingPlansProvider),
            icon: const Icon(Icons.refresh),
            label: const Text('Spróbuj ponownie'),
          ),
        ],
      ),
      data: (plans) {
        if (plans.isEmpty && generatedPlans.isEmpty) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 32),
            child: Column(
              children: [
                Icon(Icons.fitness_center, size: 40, color: AppColors.sageMid),
                SizedBox(height: 8),
                Text('Nie masz jeszcze żadnych planów'),
                SizedBox(height: 4),
                Text(
                  'Dodaj plan treningowy, aby zacząć.',
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              ],
            ),
          );
        }

        return Column(
          children: [
            ...plans.map((plan) => TrainingPlanCard(plan: plan)),
            ...generatedPlans.map((plan) => GeneratedPlanCard(plan: plan)),
          ],
        );
      },
    );
  }
}
