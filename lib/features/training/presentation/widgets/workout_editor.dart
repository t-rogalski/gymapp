import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/training_models.dart';
import '../providers/training_provider.dart';
import 'exercise_picker_sheet.dart';
import 'exercise_prescription_tile.dart';

class WorkoutEditor extends ConsumerStatefulWidget {
  const WorkoutEditor({
    required this.workout,
    required this.showRir,
    required this.onChanged,
    required this.onRemove,
    super.key,
  });

  final WorkoutDraft workout;
  final bool showRir;
  final ValueChanged<WorkoutDraft> onChanged;
  final VoidCallback onRemove;

  @override
  ConsumerState<WorkoutEditor> createState() => _WorkoutEditorState();
}

class _WorkoutEditorState extends ConsumerState<WorkoutEditor> {
  @override
  Widget build(BuildContext context) {
    final catalog = ref.watch(exerciseCatalogProvider).valueOrNull ?? [];
    final exercisesById = {
      for (final exercise in catalog) exercise.id: exercise,
    };

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    initialValue: widget.workout.name,
                    maxLength: 100,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      labelText: 'Nazwa treningu',
                      counterText: '',
                    ),
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Podaj nazwę treningu'
                        : null,
                    onChanged: (name) =>
                        widget.onChanged(widget.workout.copyWith(name: name)),
                  ),
                ),
                IconButton(
                  tooltip: 'Usuń trening',
                  onPressed: widget.onRemove,
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ...List.generate(widget.workout.exercises.length, (index) {
              final prescription = widget.workout.exercises[index];
              return ExercisePrescriptionTile(
                key: ValueKey(prescription.exerciseId),
                exerciseName:
                    exercisesById[prescription.exerciseId]?.name ??
                    'Ćwiczenie ${prescription.exerciseId}',
                prescription: prescription,
                showRir: widget.showRir,
                onChanged: (updated) => _updateExercise(index, updated),
                onReplace: () => _replaceExercise(index),
                onRemove: () => _removeExercise(index),
              );
            }),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: _addExercise,
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.sageDark,
                ),
                icon: const Icon(Icons.add),
                label: const Text('Dodaj ćwiczenie'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _addExercise() async {
    final selected = await showModalBottomSheet<ExerciseCatalogModel>(
      context: context,
      isScrollControlled: true,
      builder: (_) => ExercisePickerSheet(
        excludedExerciseIds: widget.workout.exercises
            .map((exercise) => exercise.exerciseId)
            .toSet(),
      ),
    );
    if (!mounted || selected == null) return;
    if (widget.workout.exercises.any(
      (item) => item.exerciseId == selected.id,
    )) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('To ćwiczenie jest już w tym treningu')),
      );
      return;
    }
    widget.onChanged(
      widget.workout.copyWith(
        exercises: [
          ...widget.workout.exercises,
          WorkoutExerciseDraft(
            exerciseId: selected.id,
            targetSets: 3,
            repMin: 8,
            repMax: 12,
            targetRir: widget.showRir ? 2 : null,
            restSeconds: 90,
          ),
        ],
      ),
    );
  }

  void _updateExercise(int index, WorkoutExerciseDraft updated) {
    final exercises = [...widget.workout.exercises];
    exercises[index] = updated;
    widget.onChanged(widget.workout.copyWith(exercises: exercises));
  }

  Future<void> _replaceExercise(int index) async {
    final selected = await showModalBottomSheet<ExerciseCatalogModel>(
      context: context,
      isScrollControlled: true,
      builder: (_) => ExercisePickerSheet(
        excludedExerciseIds: {
          for (var i = 0; i < widget.workout.exercises.length; i++)
            if (i != index) widget.workout.exercises[i].exerciseId,
        },
      ),
    );
    if (!mounted || selected == null) return;
    _updateExercise(
      index,
      widget.workout.exercises[index].copyWith(exerciseId: selected.id),
    );
  }

  void _removeExercise(int index) {
    final exercises = [...widget.workout.exercises]..removeAt(index);
    widget.onChanged(widget.workout.copyWith(exercises: exercises));
  }
}
