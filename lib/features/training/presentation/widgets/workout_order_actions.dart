import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class WorkoutOrderActions extends StatelessWidget {
  const WorkoutOrderActions({
    required this.isSaving,
    required this.onUndo,
    required this.onConfirm,
    super.key,
  });

  final bool isSaving;
  final VoidCallback onUndo;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.warmWhite,
      elevation: 12,
      borderRadius: BorderRadius.circular(20),
      child: SizedBox(
        width: MediaQuery.sizeOf(context).width - 32,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              TextButton.icon(
                onPressed: isSaving ? null : onUndo,
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.sageDark,
                ),
                icon: const Icon(Icons.undo_rounded),
                label: const Text('Cofnij'),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: SizedBox(
                  height: 48,
                  child: FilledButton.icon(
                    onPressed: isSaving ? null : onConfirm,
                    icon: isSaving
                        ? const SizedBox.square(
                            dimension: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.check_rounded),
                    label: Text(isSaving ? 'Zapisywanie…' : 'Zatwierdź'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
