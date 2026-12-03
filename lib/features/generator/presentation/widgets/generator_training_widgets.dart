import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class GeneratorLevelSelector extends StatelessWidget {
  const GeneratorLevelSelector({
    required this.selected,
    required this.onChanged,
    super.key,
  });

  final String selected;
  final ValueChanged<String> onChanged;

  static const _levels = [
    ('beginner', 'Początkujący', '🌱'),
    ('intermediate', 'Średnio-\nzaawansowany', '💪'),
    ('advanced', 'Zaawansowany', '🔥'),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: _levels.map((level) {
        final isSelected = selected == level.$1;
        return Expanded(
          child: GestureDetector(
            onTap: () => onChanged(level.$1),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 4),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.sage.withValues(alpha: 0.1)
                    : AppColors.warmWhite,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected ? AppColors.sageDark : AppColors.creamDark,
                  width: isSelected ? 2 : 1,
                ),
              ),
              child: Column(
                children: [
                  Text(level.$3, style: const TextStyle(fontSize: 20)),
                  const SizedBox(height: 6),
                  Text(
                    level.$2,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.w400,
                      color: isSelected
                          ? AppColors.sageDark
                          : AppColors.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class GeneratorDaysSlider extends StatelessWidget {
  const GeneratorDaysSlider({
    required this.value,
    required this.onChanged,
    super.key,
  });

  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '$value dni / tydzień',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.sageDark,
          ),
        ),
        Slider(
          value: value.toDouble(),
          min: 2,
          max: 6,
          divisions: 4,
          activeColor: AppColors.sageMid,
          onChanged: (v) => onChanged(v.round()),
        ),
      ],
    );
  }
}
