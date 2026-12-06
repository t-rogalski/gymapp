import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/training_models.dart';
import '../../domain/rep_target.dart';
import '../providers/training_provider.dart';
import 'exercise_picker_sheet.dart';
import 'exercise_prescription_tile.dart';
import 'plan_form_section.dart';
import 'workout_editor_header.dart';

class WorkoutEditor extends ConsumerStatefulWidget {
  const WorkoutEditor({
    required this.workout,
    required this.showRir,
    required this.onChanged,
    required this.onRemove,
    this.dayNumber = 1,
    this.initiallyExpanded = true,
    super.key,
  });

  final WorkoutDraft workout;
  final bool showRir;
  final ValueChanged<WorkoutDraft> onChanged;
  final VoidCallback onRemove;
  final int dayNumber;
  final bool initiallyExpanded;

  @override
  ConsumerState<WorkoutEditor> createState() => _WorkoutEditorState();
}

class _WorkoutEditorState extends ConsumerState<WorkoutEditor> {
  late bool _expanded = widget.initiallyExpanded;
  int? _justAddedId;

  @override
  Widget build(BuildContext context) {
    final catalog = ref.watch(exerciseCatalogProvider).valueOrNull ?? [];
    final exercisesById = {
      for (final exercise in catalog) exercise.id: exercise,
    };
    final exercises = widget.workout.exercises;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          WorkoutEditorHeader(
            dayNumber: widget.dayNumber,
            workout: widget.workout,
            expanded: _expanded,
            onToggle: () => setState(() => _expanded = !_expanded),
            onNameChanged: (name) =>
                widget.onChanged(widget.workout.copyWith(name: name)),
            onRemove: widget.onRemove,
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            alignment: Alignment.topCenter,
            child: !_expanded
                ? const SizedBox(width: double.infinity)
                : Container(
                    width: double.infinity,
                    color: AppColors.cream.withValues(alpha: 0.6),
                    padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
                    child: Column(
                      children: [
                        if (exercises.isEmpty) const _EmptyExercises(),
                        ...List.generate(exercises.length, (index) {
                          final prescription = exercises[index];
                          return ExercisePrescriptionTile(
                            key: ValueKey(prescription.exerciseId),
                            position: index + 1,
                            initiallyExpanded:
                                prescription.exerciseId == _justAddedId,
                            exerciseName:
                                exercisesById[prescription.exerciseId]?.name ??
                                'Ćwiczenie ${prescription.exerciseId}',
                            prescription: prescription,
                            showRir: widget.showRir,
                            onChanged: (updated) =>
                                _updateExercise(index, updated),
                            onReplace: () => _replaceExercise(index),
                            onRemove: () => _removeExercise(index),
                          );
                        }),
                        PlanAddButton(
                          label: 'Dodaj ćwiczenie',
                          compact: true,
                          onPressed: _addExercise,
                        ),
                      ],
                    ),
                  ),
          ),
        ],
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
    _justAddedId = selected.id;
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
            repMin: selected.rirOnly ? null : defaultRepMin,
            repMax: selected.rirOnly ? null : defaultRepMax,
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
      widget.workout.exercises[index].withExercise(selected),
    );
  }

  void _removeExercise(int index) {
    final exercises = [...widget.workout.exercises]..removeAt(index);
    widget.onChanged(widget.workout.copyWith(exercises: exercises));
  }
}

class _EmptyExercises extends StatelessWidget {
  const _EmptyExercises();

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.fromLTRB(8, 4, 8, 14),
    child: Row(
      children: [
        Icon(Icons.fitness_center_rounded, color: AppColors.textMuted),
        SizedBox(width: 12),
        Expanded(
          child: Text(
            'Brak ćwiczeń. Dodaj pierwsze, aby zbudować trening.',
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ),
      ],
    ),
  );
}
