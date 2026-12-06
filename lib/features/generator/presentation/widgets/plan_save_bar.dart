import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Bottom bar with the "Zatwierdź plan" action and incomplete-plan notice.
class PlanSaveBar extends StatelessWidget {
  const PlanSaveBar({
    required this.isComplete,
    required this.isSaving,
    required this.onSave,
    super.key,
  });

  final bool isComplete;
  final bool isSaving;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) => SafeArea(
    child: Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!isComplete)
            const Padding(
              padding: EdgeInsets.only(bottom: 8),
              child: Text(
                'Brakuje ćwiczeń w co najmniej jednym slocie. '
                'Nie można jeszcze zapisać planu.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
              ),
            ),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: isSaving || !isComplete ? null : onSave,
              icon: isSaving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.save_outlined),
              label: Text(isSaving ? 'Zapisywanie...' : 'Zatwierdź plan'),
            ),
          ),
        ],
      ),
    ),
  );
}
