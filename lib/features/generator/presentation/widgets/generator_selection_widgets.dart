import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class GeneratorGoalChips extends StatelessWidget {
  const GeneratorGoalChips({
    required this.selected,
    required this.onChanged,
    super.key,
  });

  final List<String> selected;
  final ValueChanged<List<String>> onChanged;

  static const _goals = {'hypertrophy': 'Hipertrofia', 'strength': 'Siła'};

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _goals.entries.map((entry) {
        final isSelected = selected.contains(entry.key);
        return FilterChip(
          label: Text(entry.value),
          selected: isSelected,
          onSelected: (_) =>
              onChanged(isSelected ? <String>[] : <String>[entry.key]),
          backgroundColor: AppColors.creamDark,
          selectedColor: AppColors.sage.withValues(alpha: 0.3),
          checkmarkColor: AppColors.sageDark,
          labelStyle: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 13,
          ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          side: BorderSide(
            color: isSelected ? AppColors.sageMid : Colors.transparent,
          ),
        );
      }).toList(),
    );
  }
}

class GeneratorEquipmentGrid extends StatelessWidget {
  const GeneratorEquipmentGrid({
    required this.selected,
    required this.onChanged,
    super.key,
  });

  final List<String> selected;
  final ValueChanged<List<String>> onChanged;

  static const _equipment = {
    'barbell': 'Sztanga',
    'dumbbell': 'Hantle',
    'machine': 'Maszyny',
    'cable': 'Wyciąg',
    'kettlebell': 'Kettlebell',
    'pull_up_bar': 'Drążek',
  };

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _equipment.entries.map((entry) {
        final isSelected = selected.contains(entry.key);
        return FilterChip(
          label: Text(entry.value),
          selected: isSelected,
          onSelected: (_) =>
              onChanged(_toggleSelection(selected, entry.key, isSelected)),
          backgroundColor: AppColors.creamDark,
          selectedColor: AppColors.sage.withValues(alpha: 0.3),
          checkmarkColor: AppColors.sageDark,
          labelStyle: TextStyle(
            color: isSelected ? AppColors.sageDark : AppColors.textPrimary,
            fontSize: 13,
          ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          side: BorderSide(
            color: isSelected ? AppColors.sageMid : Colors.transparent,
          ),
        );
      }).toList(),
    );
  }
}

class GeneratorInjuryGrid extends StatelessWidget {
  const GeneratorInjuryGrid({
    required this.selected,
    required this.onChanged,
    super.key,
  });

  final List<String> selected;
  final ValueChanged<List<String>> onChanged;

  static const _joints = {
    'shoulder': 'Bark',
    'elbow': 'Łokieć',
    'knee': 'Kolano',
    'lower_back': 'Dolny odcinek pleców',
  };

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _joints.entries.map((entry) {
        final isSelected = selected.contains(entry.key);
        return FilterChip(
          label: Text(entry.value),
          selected: isSelected,
          onSelected: (_) =>
              onChanged(_toggleSelection(selected, entry.key, isSelected)),
          backgroundColor: AppColors.creamDark,
          selectedColor: AppColors.blush.withValues(alpha: 0.3),
          checkmarkColor: AppColors.blushDark,
          labelStyle: TextStyle(color: AppColors.textPrimary, fontSize: 13),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          side: BorderSide(
            color: isSelected ? AppColors.blushDark : Colors.transparent,
          ),
        );
      }).toList(),
    );
  }
}

List<String> _toggleSelection(
  List<String> selected,
  String value,
  bool active,
) {
  final updated = List<String>.from(selected);
  if (active) {
    updated.remove(value);
  } else {
    updated.add(value);
  }
  return updated;
}

const equipmentRequiredMessage = 'Wybierz co najmniej jeden element sprzętu';

/// Shown under the equipment grid while nothing is selected: plans need at
/// least one item (registration and the profile do not).
class EquipmentRequiredHint extends StatelessWidget {
  const EquipmentRequiredHint({required this.visible, super.key});

  final bool visible;

  @override
  Widget build(BuildContext context) {
    if (!visible) return const SizedBox.shrink();
    return const Padding(
      padding: EdgeInsets.only(top: 8),
      child: Text(
        equipmentRequiredMessage,
        style: TextStyle(fontSize: 13, color: AppColors.blushDark),
      ),
    );
  }
}
