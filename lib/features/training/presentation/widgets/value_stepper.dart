import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Compact "− value +" control used in the plan editor instead of tiny
/// text fields. A null value (e.g. no RIR) shows a dash; with [nullable]
/// stepping below [min] clears the value again.
class ValueStepper extends StatelessWidget {
  const ValueStepper({
    required this.label,
    required this.value,
    required this.onChanged,
    this.min = 0,
    this.max = 999,
    this.step = 1,
    this.suffix = '',
    this.nullable = false,
    super.key,
  });

  final String label;
  final int? value;
  final ValueChanged<int?> onChanged;
  final int min;
  final int max;
  final int step;
  final String suffix;
  final bool nullable;

  bool get _canDecrease => value != null && (value! > min || nullable);
  bool get _canIncrease => value == null || value! < max;

  void _decrease() {
    if (value! - step < min) return onChanged(nullable ? null : min);
    onChanged(value! - step);
  }

  void _increase() =>
      onChanged(value == null ? min : (value! + step).clamp(min, max));

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(4, 6, 4, 4),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.creamDark),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondary,
            ),
          ),
          Row(
            children: [
              _button(
                Icons.remove,
                'Zmniejsz: $label',
                _canDecrease,
                _decrease,
              ),
              Expanded(
                child: Text(
                  value == null ? '—' : '$value$suffix',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              _button(Icons.add, 'Zwiększ: $label', _canIncrease, _increase),
            ],
          ),
        ],
      ),
    );
  }

  Widget _button(
    IconData icon,
    String tooltip,
    bool enabled,
    VoidCallback onPressed,
  ) => IconButton(
    tooltip: tooltip,
    onPressed: enabled ? onPressed : null,
    visualDensity: VisualDensity.compact,
    iconSize: 18,
    color: AppColors.sageDark,
    disabledColor: AppColors.textMuted.withValues(alpha: 0.5),
    icon: Icon(icon),
  );
}

/// Lays out steppers in two equal columns.
class StepperGrid extends StatelessWidget {
  const StepperGrid({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      const spacing = 8.0;
      final width = (constraints.maxWidth - spacing) / 2;
      return Wrap(
        spacing: spacing,
        runSpacing: spacing,
        children: [
          for (final child in children) SizedBox(width: width, child: child),
        ],
      );
    },
  );
}
