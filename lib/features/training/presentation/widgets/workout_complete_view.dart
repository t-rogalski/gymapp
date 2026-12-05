import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import 'workout_exercise_progress_list.dart';

class WorkoutCompleteView extends StatelessWidget {
  const WorkoutCompleteView({
    required this.workoutName,
    required this.weekNumber,
    required this.exerciseNames,
    required this.results,
    required this.canUndo,
    required this.isFinishing,
    required this.onUndo,
    required this.onFinish,
    super.key,
  });

  final String workoutName;
  final int weekNumber;
  final List<String> exerciseNames;
  final List<List<String>> results;
  final bool canUndo;
  final bool isFinishing;
  final VoidCallback onUndo;
  final VoidCallback onFinish;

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
          'Tydzień $weekNumber · $workoutName · $completedSetCount '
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
            onPressed: isFinishing ? null : onFinish,
            child: isFinishing
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Zakończ'),
          ),
        ),
      ],
    );
  }
}
