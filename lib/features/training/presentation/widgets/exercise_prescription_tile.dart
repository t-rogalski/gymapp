import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/rep_target.dart';
import '../../domain/training_models.dart';
import 'exercise_tile_parts.dart';
import 'value_stepper.dart';

/// One exercise in the plan editor: a one-line summary that expands into
/// steppers for sets, reps, RIR and rest.
class ExercisePrescriptionTile extends StatefulWidget {
  const ExercisePrescriptionTile({
    required this.exerciseName,
    required this.prescription,
    required this.showRir,
    required this.onChanged,
    required this.onReplace,
    required this.onRemove,
    this.position = 1,
    this.initiallyExpanded = false,
    super.key,
  });

  final String exerciseName;
  final WorkoutExerciseDraft prescription;
  final bool showRir;
  final ValueChanged<WorkoutExerciseDraft> onChanged;
  final VoidCallback onReplace;
  final VoidCallback onRemove;
  final int position;
  final bool initiallyExpanded;

  @override
  State<ExercisePrescriptionTile> createState() =>
      _ExercisePrescriptionTileState();
}

class _ExercisePrescriptionTileState extends State<ExercisePrescriptionTile> {
  late bool _expanded = widget.initiallyExpanded;

  WorkoutExerciseDraft get _p => widget.prescription;

  String get _summary {
    final rir = widget.showRir ? _p.targetRir : null;
    final target = repTargetLabel(
      repMin: _p.repMin,
      repMax: _p.repMax,
      rir: rir,
    );
    return [
      '${_p.targetSets} × $target',
      if (!_p.isRirOnly && rir != null) 'RIR $rir',
      'przerwa ${_p.restSeconds} s',
    ].join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppColors.warmWhite,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: _expanded ? AppColors.sageMid : AppColors.creamDark,
        ),
      ),
      child: Column(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => setState(() => _expanded = !_expanded),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 4, 10),
              child: Row(
                children: [
                  ExercisePositionBadge(position: widget.position),
                  const SizedBox(width: 12),
                  Expanded(child: _titleAndSummary()),
                  ExerciseTileMenu(
                    onReplace: widget.onReplace,
                    onRemove: widget.onRemove,
                  ),
                  AnimatedRotation(
                    turns: _expanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: const Icon(
                      Icons.expand_more_rounded,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            alignment: Alignment.topCenter,
            child: _expanded
                ? Padding(
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                    child: StepperGrid(children: _steppers()),
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }

  List<Widget> _steppers() => [
    ValueStepper(
      label: 'Serie',
      value: _p.targetSets,
      min: 1,
      max: 20,
      onChanged: (v) => widget.onChanged(_p.copyWith(targetSets: v!)),
    ),
    ValueStepper(
      label: 'Przerwa',
      value: _p.restSeconds,
      max: 600,
      step: 15,
      suffix: ' s',
      onChanged: (v) => widget.onChanged(_p.copyWith(restSeconds: v!)),
    ),
    if (!_p.isRirOnly) ...[
      ValueStepper(
        label: 'Powt. od',
        value: _p.repMin,
        min: 1,
        max: _p.repMax!,
        onChanged: (v) => widget.onChanged(_p.copyWith(repMin: v)),
      ),
      ValueStepper(
        label: 'Powt. do',
        value: _p.repMax,
        min: _p.repMin!,
        max: 100,
        onChanged: (v) => widget.onChanged(_p.copyWith(repMax: v)),
      ),
    ],
    if (widget.showRir)
      ValueStepper(
        label: 'RIR',
        value: _p.targetRir,
        max: 4,
        nullable: true,
        onChanged: (v) => widget.onChanged(_p.copyWith(targetRir: v)),
      ),
  ];

  Widget _titleAndSummary() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        widget.exerciseName,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
      const SizedBox(height: 2),
      Text(
        _summary,
        style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
      ),
    ],
  );
}
