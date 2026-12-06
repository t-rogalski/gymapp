import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../training/data/training_repository.dart';
import '../../../training/presentation/providers/training_provider.dart';
import '../../domain/generated_plan.dart';
import '../widgets/generated_exercise_slot_card.dart';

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
    body: Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: TextField(
            controller: _nameController,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              labelText: 'Nazwa planu',
              border: OutlineInputBorder(),
            ),
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            children: [
              for (var dayIndex = 0; dayIndex < _plan.days.length; dayIndex++)
                _buildDay(dayIndex),
            ],
          ),
        ),
      ],
    ),
    bottomNavigationBar: SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!_plan.isComplete)
              const Padding(
                padding: EdgeInsets.only(bottom: 8),
                child: Text(
                  'Brakuje ćwiczeń w co najmniej jednym slocie. '
                  'Nie można jeszcze zapisać planu.',
                  textAlign: TextAlign.center,
                ),
              ),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _isSaving || !_plan.isComplete ? null : _savePlan,
                icon: _isSaving
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.save_outlined),
                label: Text(_isSaving ? 'Zapisywanie...' : 'Zatwierdź plan'),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Widget _buildDay(int dayIndex) {
    final day = _plan.days[dayIndex];
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ExpansionTile(
        initiallyExpanded: true,
        title: Text('Dzień ${day.dayNumber} · ${day.name}'),
        children: [
          for (var slotIndex = 0; slotIndex < day.slots.length; slotIndex++)
            GeneratedExerciseSlotCard(
              slot: day.slots[slotIndex],
              onSelect: (exercise) =>
                  _selectExercise(dayIndex, slotIndex, exercise),
            ),
        ],
      ),
    );
  }
}
