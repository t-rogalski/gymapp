import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import 'workout_exercise_progress_list.dart';

class WorkoutRestView extends StatelessWidget {
  const WorkoutRestView({
    required this.remainingSeconds,
    required this.totalSeconds,
    required this.exerciseNames,
    required this.results,
    required this.currentExerciseIndex,
    required this.onUndo,
    required this.onSkip,
    super.key,
  });

  final int remainingSeconds;
  final int totalSeconds;
  final List<String> exerciseNames;
  final List<List<String>> results;
  final int currentExerciseIndex;
  final VoidCallback onUndo;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final minutes = (remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (remainingSeconds % 60).toString().padLeft(2, '0');
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
      children: [
        const Icon(
          Icons.self_improvement_rounded,
          color: AppColors.sageDark,
          size: 48,
        ),
        const SizedBox(height: 16),
        Text(
          'Czas na przerwę',
          style: Theme.of(context).textTheme.titleLarge,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        Text(
          '$minutes:$seconds',
          style: Theme.of(context).textTheme.displayLarge?.copyWith(
            color: AppColors.sageDark,
            fontWeight: FontWeight.w700,
            fontFamily: 'monospace',
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 20),
        LinearProgressIndicator(
          value: totalSeconds == 0 ? 0 : remainingSeconds / totalSeconds,
          minHeight: 6,
          borderRadius: BorderRadius.circular(8),
          backgroundColor: AppColors.creamDark,
          color: AppColors.sageDark,
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: FilledButton.icon(
            onPressed: onUndo,
            icon: const Icon(Icons.undo_rounded),
            label: const Text('Cofnij i popraw serię'),
          ),
        ),
        Align(
          alignment: Alignment.center,
          child: TextButton.icon(
            onPressed: onSkip,
            icon: const Icon(Icons.skip_next_rounded),
            label: const Text('Pomiń przerwę'),
            style: TextButton.styleFrom(foregroundColor: AppColors.sageDark),
          ),
        ),
        const SizedBox(height: 28),
        WorkoutExerciseProgressList(
          exerciseNames: exerciseNames,
          results: results,
          currentExerciseIndex: currentExerciseIndex,
          isResting: true,
        ),
      ],
    );
  }
}
