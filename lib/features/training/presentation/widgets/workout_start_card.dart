import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/training_models.dart';
import 'workout_picker_sheet.dart';

class WorkoutStartCard extends StatelessWidget {
  const WorkoutStartCard({
    required this.workouts,
    required this.selectedWorkout,
    required this.onWorkoutSelected,
    required this.onStart,
    super.key,
  });

  final List<TrainingWorkoutModel> workouts;
  final TrainingWorkoutModel selectedWorkout;
  final ValueChanged<TrainingWorkoutModel> onWorkoutSelected;
  final VoidCallback onStart;

  Future<void> _chooseWorkout(BuildContext context) async {
    final selected = await showModalBottomSheet<TrainingWorkoutModel>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.warmWhite,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => WorkoutPickerSheet(
        workouts: workouts,
        selectedWorkoutId: selectedWorkout.id,
      ),
    );
    if (!context.mounted || selected == null) return;
    onWorkoutSelected(selected);
  }

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
      side: const BorderSide(color: AppColors.creamDark),
    );

    return Material(
      color: AppColors.warmWhite,
      elevation: 12,
      shadowColor: AppColors.textPrimary.withValues(alpha: 0.18),
      shape: shape,
      child: SizedBox(
        width: MediaQuery.sizeOf(context).width - 32,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Semantics(
                button: true,
                label:
                    'Zmień wybrany trening, '
                    'obecnie Trening ${selectedWorkout.dayOrder}: '
                    '${selectedWorkout.name}',
                child: InkWell(
                  onTap: () => _chooseWorkout(context),
                  borderRadius: BorderRadius.circular(14),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 6,
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: AppColors.sage.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.fitness_center_rounded,
                            color: AppColors.sageDark,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'WYBRANY TRENING',
                                style: Theme.of(context).textTheme.labelSmall
                                    ?.copyWith(
                                      color: AppColors.textSecondary,
                                      fontWeight: FontWeight.w700,
                                    ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                'Trening ${selectedWorkout.dayOrder} · '
                                '${selectedWorkout.name}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.titleSmall
                                    ?.copyWith(
                                      color: AppColors.textPrimary,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: AppColors.sageDark,
                          size: 28,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: FilledButton.icon(
                  onPressed: onStart,
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: const Text('Rozpocznij trening'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
