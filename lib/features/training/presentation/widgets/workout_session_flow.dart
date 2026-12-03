import 'dart:async';

import 'package:flutter/material.dart';

import '../../domain/training_models.dart';
import 'workout_complete_view.dart';
import 'workout_rest_view.dart';
import 'workout_set_entry_view.dart';

enum _SessionPhase { set, rest, complete }

class _SetSubmission {
  const _SetSubmission({
    required this.exerciseIndex,
    required this.setNumber,
    required this.weight,
    required this.reps,
  });

  final int exerciseIndex;
  final int setNumber;
  final String weight;
  final String reps;

  String get summary =>
      '${weight.isEmpty ? '—' : weight} kg × '
      '${reps.isEmpty ? '—' : reps} powt.';
}

class WorkoutSessionFlow extends StatefulWidget {
  const WorkoutSessionFlow({
    required this.workout,
    required this.exercises,
    required this.exerciseNames,
    super.key,
  });

  final TrainingWorkoutModel workout;
  final List<WorkoutExerciseModel> exercises;
  final Map<int, String> exerciseNames;

  @override
  State<WorkoutSessionFlow> createState() => _WorkoutSessionFlowState();
}

class _WorkoutSessionFlowState extends State<WorkoutSessionFlow> {
  final _weightController = TextEditingController();
  final _repsController = TextEditingController();
  final _submissionHistory = <_SetSubmission>[];
  late final List<List<String>> _exerciseResults;
  late final List<String> _exerciseNames;
  var _exerciseIndex = 0;
  var _setNumber = 1;
  var _remainingSeconds = 0;
  var _restDuration = 0;
  var _phase = _SessionPhase.set;
  Timer? _timer;

  WorkoutExerciseModel get _exercise => widget.exercises[_exerciseIndex];

  @override
  void initState() {
    super.initState();
    _exerciseResults = List.generate(
      widget.exercises.length,
      (_) => <String>[],
    );
    _exerciseNames = widget.exercises
        .map(
          (exercise) =>
              widget.exerciseNames[exercise.exerciseId] ??
              'Ćwiczenie ${exercise.exerciseId}',
        )
        .toList(growable: false);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _weightController.dispose();
    _repsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return switch (_phase) {
      _SessionPhase.set => WorkoutSetEntryView(
        exerciseName: _exerciseNames[_exerciseIndex],
        setNumber: _setNumber,
        prescription: _exercise,
        weightController: _weightController,
        repsController: _repsController,
        exerciseNames: _exerciseNames,
        results: _exerciseResults,
        currentExerciseIndex: _exerciseIndex,
        canUndo: _submissionHistory.isNotEmpty,
        onUndo: _undoLastSet,
        onSubmit: _submitSet,
      ),
      _SessionPhase.rest => WorkoutRestView(
        remainingSeconds: _remainingSeconds,
        totalSeconds: _restDuration,
        exerciseNames: _exerciseNames,
        results: _exerciseResults,
        currentExerciseIndex: _exerciseIndex,
        onUndo: _undoLastSet,
        onSkip: _advance,
      ),
      _SessionPhase.complete => WorkoutCompleteView(
        workoutName: widget.workout.name,
        exerciseNames: _exerciseNames,
        results: _exerciseResults,
        canUndo: _submissionHistory.isNotEmpty,
        onUndo: _undoLastSet,
      ),
    };
  }

  void _submitSet() {
    final submission = _SetSubmission(
      exerciseIndex: _exerciseIndex,
      setNumber: _setNumber,
      weight: _weightController.text.trim(),
      reps: _repsController.text.trim(),
    );
    _submissionHistory.add(submission);
    _exerciseResults[_exerciseIndex].add(submission.summary);
    final isLastSet =
        _setNumber >= _exercise.targetSets &&
        _exerciseIndex == widget.exercises.length - 1;
    if (isLastSet) {
      setState(() => _phase = _SessionPhase.complete);
      return;
    }

    final restSeconds = _exercise.restSeconds;
    if (restSeconds <= 0) {
      _advance();
      return;
    }
    _timer?.cancel();
    setState(() {
      _restDuration = restSeconds;
      _remainingSeconds = restSeconds;
      _phase = _SessionPhase.rest;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
      } else if (_remainingSeconds <= 1) {
        timer.cancel();
        _advance();
      } else {
        setState(() => _remainingSeconds--);
      }
    });
  }

  void _advance() {
    _timer?.cancel();
    if (_setNumber < _exercise.targetSets) {
      setState(() {
        _setNumber++;
        _remainingSeconds = 0;
        _phase = _SessionPhase.set;
      });
    } else if (_exerciseIndex < widget.exercises.length - 1) {
      setState(() {
        _exerciseIndex++;
        _setNumber = 1;
        _remainingSeconds = 0;
        _phase = _SessionPhase.set;
      });
    } else {
      setState(() => _phase = _SessionPhase.complete);
    }
    _weightController.clear();
    _repsController.clear();
  }

  void _undoLastSet() {
    if (_submissionHistory.isEmpty) return;
    _timer?.cancel();
    final previous = _submissionHistory.removeLast();
    _exerciseResults[previous.exerciseIndex].removeLast();
    _weightController.text = previous.weight;
    _repsController.text = previous.reps;
    setState(() {
      _exerciseIndex = previous.exerciseIndex;
      _setNumber = previous.setNumber;
      _remainingSeconds = 0;
      _phase = _SessionPhase.set;
    });
  }
}
