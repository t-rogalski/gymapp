import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/exercise_label_mapper.dart';
import '../../domain/training_models.dart';
import '../providers/training_provider.dart';

class ExercisePickerSheet extends ConsumerStatefulWidget {
  const ExercisePickerSheet({required this.excludedExerciseIds, super.key});

  final Set<int> excludedExerciseIds;

  @override
  ConsumerState<ExercisePickerSheet> createState() =>
      _ExercisePickerSheetState();
}

class _ExercisePickerSheetState extends ConsumerState<ExercisePickerSheet> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final exercises = ref.watch(exerciseCatalogProvider);
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 16,
          bottom: MediaQuery.viewInsetsOf(context).bottom + 16,
        ),
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.72,
          child: Column(
            children: [
              TextField(
                autofocus: true,
                decoration: const InputDecoration(
                  labelText: 'Szukaj ćwiczenia',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) => setState(() => _query = value.trim()),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: exercises.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (error, _) => Center(
                    child: Text('Nie udało się pobrać ćwiczeń: $error'),
                  ),
                  data: (items) {
                    final filtered = items
                        .where(
                          (exercise) =>
                              !widget.excludedExerciseIds.contains(
                                exercise.id,
                              ) &&
                              exercise.name.toLowerCase().contains(
                                _query.toLowerCase(),
                              ),
                        )
                        .toList();
                    if (filtered.isEmpty) {
                      return const Center(
                        child: Text('Brak dostępnych pasujących ćwiczeń'),
                      );
                    }
                    return ListView.builder(
                      itemCount: filtered.length,
                      itemBuilder: (context, index) {
                        final exercise = filtered[index];
                        return ListTile(
                          title: Text(exercise.name),
                          subtitle: Text(_subtitle(exercise)),
                          trailing: const Icon(
                            Icons.add_circle_outline,
                            color: AppColors.sageDark,
                          ),
                          onTap: () => Navigator.pop(context, exercise),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _subtitle(ExerciseCatalogModel exercise) {
    final details = <String>[
      if (exercise.equipment.isNotEmpty)
        ExerciseLabelMapper.equipmentLabel(exercise.equipment),
      ...exercise.primaryMuscles.map(ExerciseLabelMapper.muscleLabel),
    ];
    return details.isEmpty ? 'Ćwiczenie' : details.join(' · ');
  }
}
