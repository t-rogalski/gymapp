import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/training_plan_editor_repository.dart';
import '../../data/training_repository.dart';
import '../../domain/training_models.dart';
import '../providers/training_provider.dart';
import '../widgets/workout_editor.dart';

class CreatePlanScreen extends ConsumerStatefulWidget {
  const CreatePlanScreen({
    this.initialPlan,
    this.initialWorkouts = const [],
    super.key,
  });

  final TrainingPlanModel? initialPlan;
  final List<WorkoutDraft> initialWorkouts;

  @override
  ConsumerState<CreatePlanScreen> createState() => _CreatePlanScreenState();
}

class _CreatePlanScreenState extends ConsumerState<CreatePlanScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final List<WorkoutDraft> _workouts;
  late final List<Key> _workoutKeys;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialPlan?.name);
    _workouts = List.of(widget.initialWorkouts);
    _workoutKeys = List.generate(_workouts.length, (_) => UniqueKey());
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.initialPlan != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEditing ? 'Edytuj plan treningowy' : 'Nowy plan treningowy',
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameController,
              maxLength: 100,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Nazwa planu',
                hintText: 'np. Trening całego ciała',
                border: OutlineInputBorder(),
              ),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Podaj nazwę planu'
                  : null,
            ),
            const SizedBox(height: 8),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.calendar_month_outlined),
              title: Text(
                'Mezocykl: ${widget.initialPlan?.mesocycleWeeks ?? 8} tygodni',
              ),
              subtitle: Text(
                isEditing ? 'Czas trwania planu' : 'Stała długość planu',
              ),
            ),
            if (isEditing) ...[
              const SizedBox(height: 8),
              Text(
                'Liczba treningów w tygodniu: ${_workouts.length}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
            const SizedBox(height: 12),
            ...List.generate(
              _workouts.length,
              (index) => WorkoutEditor(
                key: _workoutKeys[index],
                workout: _workouts[index],
                onChanged: (workout) =>
                    setState(() => _workouts[index] = workout),
                onRemove: () => _removeWorkout(index),
              ),
            ),
            OutlinedButton.icon(
              onPressed: _isSaving ? null : _addWorkout,
              icon: const Icon(Icons.add),
              label: const Text('Dodaj trening'),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _isSaving ? null : _savePlan,
              child: _isSaving
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(isEditing ? 'Zapisz zmiany' : 'Zapisz plan'),
            ),
          ],
        ),
      ),
    );
  }

  void _addWorkout() {
    setState(() {
      _workoutKeys.add(UniqueKey());
      _workouts.add(WorkoutDraft(name: 'Trening ${_workouts.length + 1}'));
    });
  }

  void _removeWorkout(int index) {
    setState(() {
      _workoutKeys.removeAt(index);
      _workouts.removeAt(index);
    });
  }

  Future<void> _savePlan() async {
    if (!_formKey.currentState!.validate()) return;
    if (_workouts.isEmpty) {
      _showError('Dodaj przynajmniej jeden trening');
      return;
    }
    if (_workouts.any(
      (workout) => workout.exercises.any(
        (exercise) => exercise.repMax < exercise.repMin,
      ),
    )) {
      _showError('Maksymalna liczba powtórzeń nie może być mniejsza od min.');
      return;
    }

    setState(() => _isSaving = true);
    try {
      final draft = TrainingPlanDraft(
        name: _nameController.text,
        workouts: List.unmodifiable(_workouts),
      );
      if (widget.initialPlan == null) {
        await ref.read(trainingRepositoryProvider).createPlan(draft);
      } else {
        await ref
            .read(trainingPlanEditorRepositoryProvider)
            .savePlan(widget.initialPlan!.id, draft);
      }
      if (mounted) {
        if (widget.initialPlan != null) {
          _invalidateEditedPlanData(widget.initialPlan!.id);
        } else {
          ref.invalidate(trainingPlansProvider);
        }
      }
      if (mounted) context.pop(true);
    } on Object catch (error) {
      if (mounted && widget.initialPlan != null) {
        _invalidateEditedPlanData(widget.initialPlan!.id);
      }
      if (mounted) _showError('Nie udało się zapisać planu: $error');
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  void _invalidateEditedPlanData(int planId) {
    ref.invalidate(trainingPlansProvider);
    ref.invalidate(editablePlanWorkoutsProvider(planId));
    ref.invalidate(planWorkoutsProvider(planId));

    final workoutIds = <int>{
      ...widget.initialWorkouts.map((workout) => workout.id).whereType<int>(),
      ..._workouts.map((workout) => workout.id).whereType<int>(),
    };
    for (final workoutId in workoutIds) {
      ref.invalidate(workoutExercisesProvider(planId, workoutId));
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
}
