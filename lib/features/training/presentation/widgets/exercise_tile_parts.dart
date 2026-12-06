import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Numbered circle shown in front of an exercise in the plan editor.
class ExercisePositionBadge extends StatelessWidget {
  const ExercisePositionBadge({required this.position, super.key});

  final int position;

  @override
  Widget build(BuildContext context) => Container(
    width: 28,
    height: 28,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: AppColors.sage.withValues(alpha: 0.35),
      shape: BoxShape.circle,
    ),
    child: Text(
      '$position',
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w700,
        color: AppColors.sageDark,
      ),
    ),
  );
}

/// "⋮" menu of an exercise in the plan editor (replace / remove).
class ExerciseTileMenu extends StatelessWidget {
  const ExerciseTileMenu({
    required this.onReplace,
    required this.onRemove,
    super.key,
  });

  final VoidCallback onReplace;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) => PopupMenuButton<VoidCallback>(
    tooltip: 'Opcje ćwiczenia',
    icon: const Icon(Icons.more_vert_rounded, color: AppColors.textSecondary),
    onSelected: (action) => action(),
    itemBuilder: (_) => [
      PopupMenuItem(
        value: onReplace,
        child: const ListTile(
          leading: Icon(Icons.swap_horiz_rounded),
          title: Text('Zmień ćwiczenie'),
        ),
      ),
      PopupMenuItem(
        value: onRemove,
        child: const ListTile(
          leading: Icon(
            Icons.delete_outline_rounded,
            color: AppColors.blushDark,
          ),
          title: Text('Usuń ćwiczenie'),
        ),
      ),
    ],
  );
}
