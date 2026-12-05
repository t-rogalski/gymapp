import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/training_models.dart';
import '../providers/training_provider.dart';

class WorkoutDetailCard extends ConsumerWidget {
  const WorkoutDetailCard({
    required this.planId,
    required this.workout,
    required this.exercisesById,
    super.key,
  });

  final int planId;
  final TrainingWorkoutModel workout;
  final Map<int, ExerciseCatalogModel> exercisesById;

  static const _tileShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(16)),
    side: BorderSide.none,
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entries = ref.watch(workoutExercisesProvider(planId, workout.id));
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        shape: _tileShape,
        collapsedShape: _tileShape,
        iconColor: AppColors.textPrimary,
        collapsedIconColor: AppColors.textPrimary,
        title: Text('Trening ${workout.dayOrder}: ${workout.name}'),
        subtitle: entries.when(
          data: (items) => Text('${items.length} ćwiczeń'),
          loading: () => const Text('Ładowanie ćwiczeń…'),
          error: (error, _) => const Text('Nie udało się pobrać ćwiczeń'),
        ),
        children: entries.when(
          data: (items) => items.map((item) {
            final name =
                exercisesById[item.exerciseId]?.name ??
                'Ćwiczenie ${item.exerciseId}';
            return ListTile(
              title: Text(name),
              subtitle: Text(
                [
                  '${item.targetSets} serie · '
                      '${item.repMin}–${item.repMax} powt.',
                  if (item.targetRir != null) 'RIR ${item.targetRir}',
                  '${item.restSeconds} s przerwy',
                ].join(' · '),
              ),
            );
          }).toList(),
          loading: () => const [
            Padding(
              padding: EdgeInsets.all(16),
              child: CircularProgressIndicator(),
            ),
          ],
          error: (error, _) => const [
            ListTile(title: Text('Nie udało się załadować ćwiczeń')),
          ],
        ),
      ),
    );
  }
}
