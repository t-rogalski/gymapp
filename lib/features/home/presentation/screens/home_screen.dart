import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../training/presentation/providers/training_provider.dart';
import '../widgets/training_plans_section.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.sageMid,
          onRefresh: () async {
            await Future.wait([
              ref.refresh(trainingPlansProvider.future),
              ref.refresh(activePlanProgressProvider.future),
            ]);
          },
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const SizedBox(height: 8),
              Text(
                'Twoje plany',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Zarządzaj swoimi treningami i planami.',
                style: TextStyle(color: AppColors.textSecondary),
              ),
              const SizedBox(height: 20),
              const TrainingPlansSection(),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () => context.push('/plans/create'),
                icon: const Icon(Icons.add),
                label: const Text('Dodaj plan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
