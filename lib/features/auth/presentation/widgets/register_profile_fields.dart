import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import 'profile_selection_fields.dart';
import 'profile_value_slider.dart';

class RegisterProfileFields extends StatelessWidget {
  const RegisterProfileFields({
    required this.experienceLevel,
    required this.onExperienceLevelChanged,
    required this.weightKg,
    required this.onWeightChanged,
    required this.heightCm,
    required this.onHeightChanged,
    required this.birthYear,
    required this.onBirthYearChanged,
    required this.goal,
    required this.onGoalChanged,
    required this.equipment,
    required this.onEquipmentChanged,
    super.key,
  });

  final String experienceLevel;
  final ValueChanged<String> onExperienceLevelChanged;
  final double weightKg;
  final ValueChanged<double> onWeightChanged;
  final int heightCm;
  final ValueChanged<int> onHeightChanged;
  final int birthYear;
  final ValueChanged<int> onBirthYearChanged;
  final String goal;
  final ValueChanged<String> onGoalChanged;
  final Set<String> equipment;
  final ValueChanged<Set<String>> onEquipmentChanged;

  @override
  Widget build(BuildContext context) {
    final latestBirthYear = DateTime.now().year - 10;

    return Column(
      children: [
        const Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Szybka konfiguracja',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        const SizedBox(height: 16),
        ProfileExperienceSelector(
          selected: experienceLevel,
          onChanged: onExperienceLevelChanged,
        ),
        const SizedBox(height: 20),
        ProfileValueSlider(
          label: 'Waga',
          value: weightKg,
          min: 40,
          max: 150,
          divisions: 220,
          unit: 'kg',
          decimals: 1,
          onChanged: onWeightChanged,
        ),
        const SizedBox(height: 8),
        ProfileValueSlider(
          label: 'Wzrost',
          value: heightCm.toDouble(),
          min: 140,
          max: 220,
          divisions: 80,
          unit: 'cm',
          onChanged: (value) => onHeightChanged(value.round()),
        ),
        const SizedBox(height: 8),
        ProfileValueSlider(
          label: 'Rok urodzenia',
          value: birthYear.toDouble(),
          min: 1940,
          max: latestBirthYear.toDouble(),
          divisions: latestBirthYear - 1940,
          unit: '',
          onChanged: (value) => onBirthYearChanged(value.round()),
        ),
        const SizedBox(height: 24),
        ProfileGoalSelector(selected: goal, onChanged: onGoalChanged),
        const SizedBox(height: 16),
        ProfileEquipmentSelector(
          selected: equipment,
          onChanged: onEquipmentChanged,
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}
