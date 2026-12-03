import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/training_models.dart';
import 'workout_exercise_progress_list.dart';

class WorkoutSetEntryView extends StatelessWidget {
  const WorkoutSetEntryView({
    required this.exerciseName,
    required this.setNumber,
    required this.prescription,
    required this.weightController,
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
  final TextEditingController weightController;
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
                  '${prescription.targetSets} serie · '
                  '${prescription.repMin}–${prescription.repMax} powtórzeń',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 6),
                Text(
                  'RIR ${prescription.targetRir} · '
                  '${prescription.restSeconds} s przerwy między seriami',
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
              onPressed: onUndo,
              icon: const Icon(Icons.undo_rounded),
              label: const Text('Cofnij ostatnią serię'),
            ),
          ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: weightController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Ciężar',
                  suffixText: 'kg',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                controller: repsController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Powtórzenia',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
          ],
        ),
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
}
