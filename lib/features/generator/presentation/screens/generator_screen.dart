import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/generator_provider.dart';
import '../widgets/generator_selection_widgets.dart';
import '../widgets/generator_training_widgets.dart';

class GeneratorScreen extends ConsumerWidget {
  const GeneratorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(generatorNotifierProvider);
    final notifier = ref.read(generatorNotifierProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              const Text(
                'Generator Planu',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Dostosuj parametry i wygeneruj swój plan',
                style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 28),

              // Goals section
              _SectionHeader(title: 'Twój cel'),
              const SizedBox(height: 12),
              GeneratorGoalChips(
                selected: config.goals,
                onChanged: (goals) => notifier.updateGoals(goals),
              ),
              const SizedBox(height: 24),

              // Level section
              _SectionHeader(title: 'Poziom zaawansowania'),
              const SizedBox(height: 12),
              GeneratorLevelSelector(
                selected: config.level,
                onChanged: (level) => notifier.updateLevel(level),
              ),
              const SizedBox(height: 24),

              // Days section
              _SectionHeader(title: 'Dni treningowe'),
              const SizedBox(height: 12),
              GeneratorDaysSlider(
                value: config.daysPerWeek,
                onChanged: (days) => notifier.updateDays(days),
              ),
              const SizedBox(height: 24),

              // Equipment section
              _SectionHeader(title: 'Dostępny sprzęt'),
              const SizedBox(height: 12),
              GeneratorEquipmentGrid(
                selected: config.availableEquipment,
                onChanged: (equip) => notifier.updateEquipment(equip),
              ),
              const SizedBox(height: 24),

              // Injured joints
              _SectionHeader(title: 'Kontuzje / odciążenie stawów'),
              const SizedBox(height: 12),
              GeneratorInjuryGrid(
                selected: config.injuredJoints,
                onChanged: (joints) => notifier.updateInjuredJoints(joints),
              ),
              const SizedBox(height: 32),

              // Generate button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: null,
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.calculate_outlined),
                      SizedBox(width: 8),
                      Text('Generuj Plan', style: TextStyle(fontSize: 16)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
    );
  }
}
