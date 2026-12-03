import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/training_models.dart';

class WorkoutPickerSheet extends StatelessWidget {
  const WorkoutPickerSheet({
    required this.workouts,
    required this.selectedWorkoutId,
    super.key,
  });

  final List<TrainingWorkoutModel> workouts;
  final int selectedWorkoutId;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.creamDark,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Wybierz trening',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 4),
            Text(
              'Wskaż trening, który chcesz teraz wykonać.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.sizeOf(context).height * 0.65,
              ),
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: workouts.length,
                separatorBuilder: (_, _) => const SizedBox(height: 6),
                itemBuilder: (context, index) {
                  final workout = workouts[index];
                  final isSelected = workout.id == selectedWorkoutId;
                  return ListTile(
                    key: ValueKey('workout-option-${workout.id}'),
                    selected: isSelected,
                    selectedTileColor: AppColors.sage.withValues(alpha: 0.16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    leading: CircleAvatar(
                      backgroundColor: isSelected
                          ? AppColors.sageDark
                          : AppColors.creamDark,
                      foregroundColor: isSelected
                          ? AppColors.warmWhite
                          : AppColors.textSecondary,
                      child: Text('${workout.dayOrder}'),
                    ),
                    title: Text(
                      'Trening ${workout.dayOrder} · ${workout.name}',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: isSelected ? AppColors.sageDark : null,
                      ),
                    ),
                    subtitle: Text(
                      isSelected ? 'Wybrany do rozpoczęcia' : '',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: isSelected ? AppColors.sageDark : null,
                      ),
                    ),
                    trailing: isSelected
                        ? const Icon(
                            Icons.check_circle_rounded,
                            color: AppColors.sageDark,
                          )
                        : const Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 16,
                            color: AppColors.textMuted,
                          ),
                    onTap: () => Navigator.of(context).pop(workout),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
