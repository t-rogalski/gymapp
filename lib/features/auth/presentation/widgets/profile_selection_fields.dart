import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Stacked vertically because the longest label does not fit in a third of
/// a phone screen. The selected icon is off, so labels never shift.
class ProfileExperienceSelector extends StatelessWidget {
  const ProfileExperienceSelector({
    required this.selected,
    required this.onChanged,
    super.key,
  });

  final String selected;
  final ValueChanged<String> onChanged;

  static const _levels = {
    'beginner': 'Początkujący',
    'intermediate': 'Średniozaawansowany',
    'advanced': 'Zaawansowany',
  };

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: SegmentedButton<String>(
        direction: Axis.vertical,
        showSelectedIcon: false,
        segments: [
          for (final option in _levels.entries)
            ButtonSegment(value: option.key, label: Text(option.value)),
        ],
        selected: {selected},
        onSelectionChanged: (value) => onChanged(value.first),
        style: SegmentedButton.styleFrom(
          selectedBackgroundColor: AppColors.sage,
          selectedForegroundColor: AppColors.warmWhite,
          // Full-height segments instead of outer tap padding, which would
          // push the first and last label off centre.
          minimumSize: const Size.fromHeight(48),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }
}

class ProfileGoalSelector extends StatelessWidget {
  const ProfileGoalSelector({
    required this.selected,
    required this.onChanged,
    super.key,
  });

  final String selected;
  final ValueChanged<String> onChanged;

  static const _goals = {'hypertrophy': 'Hipertrofia', 'strength': 'Siła'};

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<String>(
      segments: [
        for (final option in _goals.entries)
          ButtonSegment(value: option.key, label: Text(option.value)),
      ],
      selected: {selected},
      onSelectionChanged: (value) => onChanged(value.first),
      style: SegmentedButton.styleFrom(
        selectedBackgroundColor: AppColors.sage,
        selectedForegroundColor: AppColors.warmWhite,
      ),
    );
  }
}

class ProfileEquipmentSelector extends StatelessWidget {
  const ProfileEquipmentSelector({
    required this.selected,
    required this.onChanged,
    super.key,
  });

  final Set<String> selected;
  final ValueChanged<Set<String>> onChanged;

  static const _equipment = {
    'barbell': 'Sztanga',
    'dumbbell': 'Hantle',
    'cable': 'Wyciągi',
    'machine': 'Maszyny',
    'pull_up_bar': 'Drążek',
  };

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Wrap(
        spacing: 8,
        children: [
          for (final option in _equipment.entries)
            FilterChip(
              label: Text(option.value),
              selected: selected.contains(option.key),
              onSelected: (isSelected) {
                final updated = Set<String>.from(selected);
                if (isSelected) {
                  updated.add(option.key);
                } else {
                  updated.remove(option.key);
                }
                onChanged(updated);
              },
            ),
        ],
      ),
    );
  }
}
