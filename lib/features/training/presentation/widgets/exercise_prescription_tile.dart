import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../domain/training_models.dart';

class ExercisePrescriptionTile extends StatelessWidget {
  const ExercisePrescriptionTile({
    required this.exerciseName,
    required this.prescription,
    required this.showRir,
    required this.onChanged,
    required this.onReplace,
    required this.onRemove,
    super.key,
  });

  final String exerciseName;
  final WorkoutExerciseDraft prescription;
  final bool showRir;
  final ValueChanged<WorkoutExerciseDraft> onChanged;
  final VoidCallback onReplace;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  exerciseName,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              IconButton(
                tooltip: 'Zmień ćwiczenie',
                onPressed: onReplace,
                icon: const Icon(Icons.swap_horiz),
              ),
              IconButton(
                tooltip: 'Usuń ćwiczenie',
                onPressed: onRemove,
                icon: const Icon(Icons.close, size: 20),
              ),
            ],
          ),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              _numberField(
                label: 'Serie',
                value: prescription.targetSets,
                minimum: 1,
                maximum: 32767,
                onChanged: (value) =>
                    onChanged(prescription.copyWith(targetSets: value)),
              ),
              _numberField(
                label: 'Powt. min',
                value: prescription.repMin,
                minimum: 1,
                maximum: 32767,
                onChanged: (value) =>
                    onChanged(prescription.copyWith(repMin: value)),
              ),
              _numberField(
                label: 'Powt. max',
                value: prescription.repMax,
                minimum: 1,
                maximum: 32767,
                onChanged: (value) =>
                    onChanged(prescription.copyWith(repMax: value)),
              ),
              if (showRir) _rirField(),
              _numberField(
                label: 'Przerwa (s)',
                value: prescription.restSeconds,
                minimum: 0,
                maximum: 32767,
                onChanged: (value) =>
                    onChanged(prescription.copyWith(restSeconds: value)),
              ),
            ],
          ),
          const Divider(height: 20),
        ],
      ),
    );
  }

  Widget _rirField() => SizedBox(
    width: 82,
    child: TextFormField(
      initialValue: prescription.targetRir?.toString() ?? '',
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      decoration: const InputDecoration(labelText: 'RIR'),
      validator: (raw) {
        if (raw == null || raw.isEmpty) return null;
        final value = int.tryParse(raw);
        if (value == null || value > 4) return 'Maks. 4';
        return null;
      },
      onChanged: (raw) =>
          onChanged(prescription.copyWith(targetRir: int.tryParse(raw))),
    ),
  );

  Widget _numberField({
    required String label,
    required int value,
    required int minimum,
    int? maximum,
    required ValueChanged<int> onChanged,
  }) {
    return SizedBox(
      width: 82,
      child: TextFormField(
        initialValue: '$value',
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(labelText: label),
        validator: (raw) {
          final parsed = int.tryParse(raw ?? '');
          if (parsed == null || parsed < minimum) return 'Min. $minimum';
          if (maximum != null && parsed > maximum) return 'Maks. $maximum';
          return null;
        },
        onChanged: (raw) {
          final parsed = int.tryParse(raw);
          if (parsed != null) onChanged(parsed);
        },
      ),
    );
  }
}
