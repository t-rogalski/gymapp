import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../training/domain/training_models.dart';
import '../../data/volume_preview_payload.dart';
import '../../data/volume_repository.dart';
import '../../domain/plan_volume.dart';

part 'volume_preview_provider.g.dart';

/// Live volume of the plan being edited. Call [schedule] on every draft
/// change; requests are debounced and out-of-date responses are dropped.
/// `null` data means "nothing to analyse yet".
@riverpod
class VolumePreview extends _$VolumePreview {
  static const debounce = Duration(milliseconds: 500);

  Timer? _timer;
  int _version = 0;
  bool _disposed = false;
  List<WorkoutDraft> _latest = const [];
  String? _goal;

  @override
  Future<PlanVolume?> build() async {
    ref.onDispose(() {
      _disposed = true;
      _timer?.cancel();
    });
    return null;
  }

  /// [goal] (e.g. from the generator) overrides the user's goal.
  void schedule(List<WorkoutDraft> workouts, {String? goal}) {
    _latest = workouts;
    _goal = goal;
    _timer?.cancel();
    final version = ++_version;
    if (!hasPreviewableExercises(workouts)) {
      state = const AsyncData(null);
      return;
    }
    _timer = Timer(debounce, () => _load(workouts, goal, version));
  }

  void retry() => schedule(_latest, goal: _goal);

  Future<void> _load(
    List<WorkoutDraft> workouts,
    String? goal,
    int version,
  ) async {
    // Keep showing the previous matrix while recalculating.
    if (state.valueOrNull == null) state = const AsyncLoading();
    final result = await AsyncValue.guard(
      () => ref
          .read(volumeRepositoryProvider)
          .previewVolume(workouts, goal: goal),
    );
    if (!_disposed && version == _version) state = result;
  }
}
