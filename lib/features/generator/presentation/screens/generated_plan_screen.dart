import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../training/data/training_repository.dart';
import '../../../training/presentation/providers/training_provider.dart';
import '../../../volume/presentation/widgets/volume_preview_section.dart';
import '../../domain/generated_plan.dart';
import '../widgets/plan_save_bar.dart';
import '../widgets/training_day_card.dart';
import '../widgets/weekly_schedule_overview.dart';

class GeneratedPlanScreen extends ConsumerStatefulWidget {
  const GeneratedPlanScreen({required this.initialPlan, super.key});

  final GeneratedPlan initialPlan;

  @override
  ConsumerState<GeneratedPlanScreen> createState() =>
      _GeneratedPlanScreenState();
}

class _GeneratedPlanScreenState extends ConsumerState<GeneratedPlanScreen> {
  late GeneratedPlan _plan = widget.initialPlan;
  late final TextEditingController _nameController = TextEditingController(
    text: widget.initialPlan.name,
  );
  bool _isSaving = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _selectExercise(
    int dayIndex,
    int slotIndex,
    ScoredExercise recommendation,
  ) {
    final days = [..._plan.days];
    final slots = [...days[dayIndex].slots];
    slots[slotIndex] = slots[slotIndex].select(recommendation);
    days[dayIndex] = days[dayIndex].copyWith(slots: slots);
    setState(() => _plan = _plan.copyWith(days: days));
  }

  Future<void> _savePlan() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Podaj nazwę planu.')));
      return;
    }
    if (!_plan.isComplete) return;

    setState(() => _isSaving = true);
    try {
      await ref
          .read(trainingRepositoryProvider)
          .createPlan(_plan.toTrainingPlanDraft(name: name));
      ref.invalidate(trainingPlansProvider);
      if (mounted) context.go('/home');
    } on Object catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Nie udało się zapisać planu: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Personalizacja planu')),
    body: ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      children: [
        WeeklyScheduleOverview(
          schedule: _plan.recommendedSchedule,
          splitName: _plan.splitName,
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _nameController,
          textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(labelText: 'Nazwa planu'),
        ),
        const SizedBox(height: 20),
        Text('TRENINGI', style: Theme.of(context).textTheme.labelSmall),
        const SizedBox(height: 8),
        for (var dayIndex = 0; dayIndex < _plan.days.length; dayIndex++)
          TrainingDayCard(
            day: _plan.days[dayIndex],
            onSelect: (slotIndex, exercise) =>
                _selectExercise(dayIndex, slotIndex, exercise),
          ),
        const SizedBox(height: 16),
        VolumePreviewSection(
          workouts: _plan.workoutDrafts,
          goal: _plan.goal,
          experienceLevel: _plan.experienceLevel,
          title: 'Objętość planu',
          subtitle: _volumeSubtitle(_plan.goal),
        ),
      ],
    ),
    bottomNavigationBar: PlanSaveBar(
      isComplete: _plan.isComplete,
      isSaving: _isSaving,
      onSave: _savePlan,
    ),
  );
}

String _volumeSubtitle(String? goal) => switch (goal) {
  'strength' => 'Cele serii dla siły; zmienia się po wymianie ćwiczeń',
  'hypertrophy' =>
    'Cele serii dla hipertrofii; zmienia się po wymianie ćwiczeń',
  _ => 'Zmienia się po wymianie ćwiczeń',
};
