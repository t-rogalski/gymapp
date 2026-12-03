import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import 'workout_exercise_progress_list.dart';

class WorkoutCompleteView extends StatelessWidget {
  const WorkoutCompleteView({
    required this.workoutName,
    required this.exerciseNames,
    required this.results,
    required this.canUndo,
    required this.onUndo,
    super.key,
  });

  final String workoutName;
  final List<String> exerciseNames;
  final List<List<String>> results;
  final bool canUndo;
  final VoidCallback onUndo;

  @override
  Widget build(BuildContext context) {
    final completedSetCount = results.fold<int>(
      0,
      (total, exerciseResults) => total + exerciseResults.length,
    );

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
      children: [
        const Icon(
          Icons.check_circle_rounded,
          color: AppColors.sageDark,
          size: 64,
        ),
        const SizedBox(height: 16),
        Text(
          'Trening zakończony!',
          style: Theme.of(context).textTheme.headlineSmall,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 6),
        Text(
          '$workoutName · $completedSetCount '
          '${completedSetCount == 1 ? 'seria' : 'serii'}',
          style: Theme.of(context).textTheme.bodyMedium,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        if (canUndo)
          TextButton.icon(
            onPressed: onUndo,
            icon: const Icon(Icons.undo_rounded),
            label: const Text('Cofnij i popraw ostatnią serię'),
          ),
        WorkoutExerciseProgressList(
          exerciseNames: exerciseNames,
          results: results,
          currentExerciseIndex: exerciseNames.length - 1,
          isComplete: true,
        ),
        const SizedBox(height: 20),
        SizedBox(
          height: 52,
          child: FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Zakończ'),
          ),
        ),
      ],
    );
  }
}
