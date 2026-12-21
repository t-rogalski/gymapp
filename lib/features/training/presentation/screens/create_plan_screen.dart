import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../auth/presentation/providers/auth_provider.dart';
import '../../data/training_plan_editor_repository.dart';
import '../../data/training_repository.dart';
import '../../domain/rep_target.dart';
import '../../domain/training_models.dart';
import '../../../volume/presentation/widgets/volume_preview_section.dart';
import '../providers/training_provider.dart';
import '../widgets/plan_form_section.dart';
import '../widgets/plan_save_bar.dart';
import '../widgets/workout_editor.dart';
import 'plan_cache_invalidation.dart';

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
    final plan = widget.initialPlan;
    final user = ref.watch(authNotifierProvider).valueOrNull;
    final isEditing = plan != null;
    final level = plan?.experienceLevel ?? user?.experienceLevel ?? 'beginner';
    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEditing ? 'Edytuj plan treningowy' : 'Nowy plan treningowy',
        ),
      ),
      bottomNavigationBar: PlanSaveBar(
        label: isEditing ? 'Zapisz zmiany' : 'Zapisz plan',
        isSaving: _isSaving,
        onSave: _savePlan,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            const PlanFormSectionHeader(title: 'Nazwa planu'),
            TextFormField(
              controller: _nameController,
              maxLength: 100,
              textCapitalization: TextCapitalization.sentences,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              decoration: const InputDecoration(
                hintText: 'np. Trening całego ciała',
                prefixIcon: Icon(Icons.edit_note_rounded),
                counterText: '',
              ),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Podaj nazwę planu'
                  : null,
            ),
            const SizedBox(height: 28),
            PlanFormSectionHeader(
              title: 'Treningi',
              subtitle: 'Dotknij treningu lub ćwiczenia, aby je rozwinąć',
              count: _workouts.length,
            ),
            ...List.generate(
              _workouts.length,
              (index) => WorkoutEditor(
                key: _workoutKeys[index],
                dayNumber: index + 1,
                initiallyExpanded:
                    _workouts.length <= 1 || _workouts[index].exercises.isEmpty,
                workout: _workouts[index],
                showRir: level != 'beginner',
                onChanged: (workout) =>
                    setState(() => _workouts[index] = workout),
                onRemove: () => _removeWorkout(index),
              ),
            ),
            PlanAddButton(
              label: 'Dodaj trening',
              onPressed: _isSaving ? null : _addWorkout,
            ),
            const SizedBox(height: 28),
            const PlanFormSectionHeader(title: 'Objętość tygodniowa'),
            VolumePreviewSection(
              workouts: List.unmodifiable(_workouts),
              goal: plan?.goal ?? user?.goal,
              experienceLevel: level,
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
        (exercise) =>
            !exercise.isRirOnly && exercise.repMax! < exercise.repMin!,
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

  void _invalidateEditedPlanData(int planId) => invalidateEditedPlan(
    ref,
    planId,
    [...widget.initialWorkouts, ..._workouts].map((w) => w.id).whereType<int>(),
  );

  void _showError(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
}
