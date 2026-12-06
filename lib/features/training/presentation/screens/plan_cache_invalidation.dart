import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../volume/presentation/providers/volume_provider.dart';
import '../providers/training_provider.dart';

/// Drops every cached view of an edited plan (workouts, exercises, volume).
void invalidateEditedPlan(WidgetRef ref, int planId, Iterable<int> workoutIds) {
  ref
    ..invalidate(trainingPlansProvider)
    ..invalidate(editablePlanWorkoutsProvider(planId))
    ..invalidate(planWorkoutsProvider(planId))
    ..invalidate(planVolumeProvider(planId));
  for (final workoutId in workoutIds.toSet()) {
    ref.invalidate(workoutExercisesProvider(planId, workoutId));
  }
}
