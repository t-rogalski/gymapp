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
  String? _level;

  @override
  Future<PlanVolume?> build() async {
    ref.onDispose(() {
      _disposed = true;
      _timer?.cancel();
    });
    return null;
  }

  /// [goal] and [experienceLevel] (e.g. from the generator or the edited
  /// plan) override the user's own goal / level.
  void schedule(
    List<WorkoutDraft> workouts, {
    String? goal,
    String? experienceLevel,
  }) {
    _latest = workouts;
    _goal = goal;
    _level = experienceLevel;
    _timer?.cancel();
    final version = ++_version;
    if (!hasPreviewableExercises(workouts)) {
      state = const AsyncData(null);
      return;
    }
    _timer = Timer(debounce, () => _load(workouts, version));
  }

  void retry() => schedule(_latest, goal: _goal, experienceLevel: _level);

  Future<void> _load(List<WorkoutDraft> workouts, int version) async {
    final goal = _goal;
    final level = _level;
    // Keep showing the previous matrix while recalculating.
    if (state.valueOrNull == null) state = const AsyncLoading();
    final result = await AsyncValue.guard(
      () => ref
          .read(volumeRepositoryProvider)
          .previewVolume(workouts, goal: goal, experienceLevel: level),
    );
    if (!_disposed && version == _version) state = result;
  }
}
