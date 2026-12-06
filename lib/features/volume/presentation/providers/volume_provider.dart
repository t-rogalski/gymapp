import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/volume_repository.dart';
import '../../domain/plan_volume.dart';

part 'volume_provider.g.dart';

/// Weekly volume per muscle for a saved plan. Invalidate after any change
/// to the plan's workouts, exercises, sets or reps.
@riverpod
Future<PlanVolume> planVolume(PlanVolumeRef ref, int planId) =>
    ref.watch(volumeRepositoryProvider).fetchPlanVolume(planId);
