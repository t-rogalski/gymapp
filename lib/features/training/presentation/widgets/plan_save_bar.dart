import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Sticky bottom bar with the plan editor's save button.
class PlanSaveBar extends StatelessWidget {
  const PlanSaveBar({
    super.key,
    required this.label,
    required this.isSaving,
    required this.onSave,
  });

  final String label;
  final bool isSaving;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(
      color: AppColors.warmWhite,
      border: Border(top: BorderSide(color: AppColors.creamDark)),
    ),
    child: SafeArea(
      minimum: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: SizedBox(
        height: 52,
        child: FilledButton.icon(
          onPressed: isSaving ? null : onSave,
          style: FilledButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          icon: isSaving
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColors.warmWhite,
                  ),
                )
              : const Icon(Icons.check_rounded),
          label: Text(label),
        ),
      ),
    ),
  );
}
