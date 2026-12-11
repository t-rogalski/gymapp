import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/generator_config.dart';
import '../../data/generator_repository.dart';
import '../providers/generator_provider.dart';
import '../widgets/generator_selection_widgets.dart';
import '../widgets/generator_training_widgets.dart';

class GeneratorScreen extends ConsumerStatefulWidget {
  const GeneratorScreen({super.key});

  @override
  ConsumerState<GeneratorScreen> createState() => _GeneratorScreenState();
}

class _GeneratorScreenState extends ConsumerState<GeneratorScreen> {
  bool _isGenerating = false;

  Future<void> _generate(GeneratorConfig config) async {
    setState(() => _isGenerating = true);
    try {
      final generatedPlan = await ref
          .read(generatorRepositoryProvider)
          .generate(config);
      if (mounted) {
        context.push('/generate/review', extra: generatedPlan);
      }
    } on Object catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Nie udało się wygenerować planu: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _isGenerating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final config = ref.watch(generatorNotifierProvider);
    final notifier = ref.read(generatorNotifierProvider.notifier);
    final canGenerate = config.availableEquipment.isNotEmpty;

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
              EquipmentRequiredHint(visible: !canGenerate),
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
                  onPressed: _isGenerating || !canGenerate
                      ? null
                      : () => _generate(config),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (_isGenerating)
                        const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      else
                        const Icon(Icons.calculate_outlined),
                      const SizedBox(width: 8),
                      Text(
                        _isGenerating ? 'Generowanie...' : 'Generuj Plan',
                        style: const TextStyle(fontSize: 16),
                      ),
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
