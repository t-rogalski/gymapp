import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/training_models.dart';
import '../../domain/rep_target.dart';
import 'workout_exercise_progress_list.dart';

class WorkoutSetEntryView extends StatelessWidget {
  const WorkoutSetEntryView({
    required this.exerciseName,
    required this.setNumber,
    required this.prescription,
    required this.valueController,
    required this.repsController,
    required this.exerciseNames,
    required this.results,
    required this.currentExerciseIndex,
    required this.canUndo,
    required this.onUndo,
    required this.onSubmit,
    super.key,
  });

  final String exerciseName;
  final int setNumber;
  final WorkoutExerciseModel prescription;
  final TextEditingController valueController;
  final TextEditingController repsController;
  final List<String> exerciseNames;
  final List<List<String>> results;
  final int currentExerciseIndex;
  final bool canUndo;
  final VoidCallback onUndo;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
      children: [
        const SizedBox(height: 8),
        Text(exerciseName, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 16),
        Card(
          color: AppColors.warmWhite,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ZALECENIA',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.sageDark,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  _prescriptionSummary(),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 6),
                Text(
                  [
                    if (prescription.targetRir != null)
                      'RIR ${prescription.targetRir}',
                    '${prescription.restSeconds} s przerwy między seriami',
                  ].join(' · '),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 22),
        Text(
          'Seria $setNumber z ${prescription.targetSets}',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        if (canUndo)
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              style: TextButton.styleFrom(foregroundColor: AppColors.sageDark),
              onPressed: onUndo,
              icon: const Icon(Icons.undo_rounded),
              label: const Text('Cofnij ostatnią serię'),
            ),
          ),
        const SizedBox(height: 12),
        _inputFields(),
        const SizedBox(height: 24),
        SizedBox(
          height: 54,
          child: FilledButton.icon(
            onPressed: onSubmit,
            icon: const Icon(Icons.check_rounded),
            label: const Text('Zatwierdź serię'),
          ),
        ),
        const SizedBox(height: 24),
        WorkoutExerciseProgressList(
          exerciseNames: exerciseNames,
          results: results,
          currentExerciseIndex: currentExerciseIndex,
        ),
      ],
    );
  }

  String _prescriptionSummary() {
    if (prescription.loadingScheme == ExerciseLoadingScheme.time) {
      final duration = prescription.repMin == prescription.repMax
          ? '${prescription.repMin} s'
          : '${prescription.repMin}–${prescription.repMax} s';
      return '${prescription.targetSets} serie · $duration';
    }
    final target = repTargetLabel(
      repMin: prescription.repMin,
      repMax: prescription.repMax,
      rir: prescription.targetRir,
      unit: 'powtórzeń',
    );
    return '${prescription.targetSets} serie · $target';
  }

  Widget _inputFields() => switch (prescription.loadingScheme) {
    ExerciseLoadingScheme.weight || ExerciseLoadingScheme.bandTension => Row(
      children: [
        Expanded(
          child: _numberField(
            controller: valueController,
            label: 'Ciężar',
            suffix: 'kg',
            decimal: true,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _numberField(controller: repsController, label: 'Powtórzenia'),
        ),
      ],
    ),
    ExerciseLoadingScheme.reps => _numberField(
      controller: valueController,
      label: 'Powtórzenia',
    ),
    ExerciseLoadingScheme.time => _numberField(
      controller: valueController,
      label: 'Czas',
      suffix: 's',
    ),
  };

  Widget _numberField({
    required TextEditingController controller,
    required String label,
    String? suffix,
    bool decimal = false,
  }) => TextField(
    controller: controller,
    keyboardType: decimal
        ? const TextInputType.numberWithOptions(decimal: true)
        : TextInputType.number,
    decoration: InputDecoration(
      labelText: label,
      suffixText: suffix,
      border: const OutlineInputBorder(),
    ),
  );
}
