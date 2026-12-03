import 'package:flutter/foundation.dart';

import '../../domain/training_models.dart';

class WorkoutOrderDraft extends ChangeNotifier {
  List<TrainingWorkoutModel>? _originalWorkouts;
  List<TrainingWorkoutModel>? _draftWorkouts;
  List<TrainingWorkoutModel>? _savedWorkouts;
  bool _isSaving = false;

  bool get hasChanges => _draftWorkouts != null;
  bool get isSaving => _isSaving;

  List<TrainingWorkoutModel> resolve(
    List<TrainingWorkoutModel> serverWorkouts,
  ) {
    if (_savedWorkouts != null && _sameOrder(_savedWorkouts!, serverWorkouts)) {
      _savedWorkouts = null;
    }
    return _draftWorkouts ?? _savedWorkouts ?? serverWorkouts;
  }

  void reorder(
    List<TrainingWorkoutModel> currentWorkouts,
    int oldIndex,
    int newIndex,
  ) {
    if (oldIndex == newIndex ||
        newIndex < 0 ||
        newIndex >= currentWorkouts.length) {
      return;
    }

    _originalWorkouts ??= [...currentWorkouts];
    final reordered = [...currentWorkouts];
    final moved = reordered.removeAt(oldIndex);
    reordered.insert(newIndex, moved);
    final updated = [
      for (var index = 0; index < reordered.length; index++)
        reordered[index].copyWith(dayOrder: index + 1),
    ];
    _draftWorkouts = _sameOrder(_originalWorkouts!, updated) ? null : updated;
    if (_draftWorkouts == null) _originalWorkouts = null;
    notifyListeners();
  }

  void undo() {
    _originalWorkouts = null;
    _draftWorkouts = null;
    notifyListeners();
  }

  Future<void> save(
    Future<List<TrainingWorkoutModel>> Function(
      List<TrainingWorkoutModel> original,
      List<TrainingWorkoutModel> reordered,
    )
    persist,
  ) async {
    final original = _originalWorkouts;
    final reordered = _draftWorkouts;
    if (_isSaving || original == null || reordered == null) return;

    _isSaving = true;
    notifyListeners();
    try {
      _savedWorkouts = await persist(original, reordered);
      _originalWorkouts = null;
      _draftWorkouts = null;
    } finally {
      _isSaving = false;
      notifyListeners();
    }
  }

  bool _sameOrder(
    List<TrainingWorkoutModel> first,
    List<TrainingWorkoutModel> second,
  ) {
    if (first.length != second.length) return false;
    for (var index = 0; index < first.length; index++) {
      if (first[index].id != second[index].id) return false;
    }
    return true;
  }
}
