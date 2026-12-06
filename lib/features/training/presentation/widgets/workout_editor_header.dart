import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/training_models.dart';

/// Header of a workout card in the plan editor: day badge, inline name,
/// exercise/set summary, menu and expand toggle.
class WorkoutEditorHeader extends StatelessWidget {
  const WorkoutEditorHeader({
    required this.dayNumber,
    required this.workout,
    required this.expanded,
    required this.onToggle,
    required this.onNameChanged,
    required this.onRemove,
    super.key,
  });

  final int dayNumber;
  final WorkoutDraft workout;
  final bool expanded;
  final VoidCallback onToggle;
  final ValueChanged<String> onNameChanged;
  final VoidCallback onRemove;

  String get _summary {
    final count = workout.exercises.length;
    final sets = workout.exercises.fold(0, (sum, e) => sum + e.targetSets);
    if (count == 0) return 'Brak ćwiczeń';
    return '${_exercisesLabel(count)} · $sets serii';
  }

  static String _exercisesLabel(int count) {
    if (count == 1) return '1 ćwiczenie';
    final mod10 = count % 10;
    final mod100 = count % 100;
    final few = mod10 >= 2 && mod10 <= 4 && (mod100 < 12 || mod100 > 14);
    return '$count ${few ? 'ćwiczenia' : 'ćwiczeń'}';
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onToggle,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 4, 12),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.sageDark,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '$dayNumber',
                style: const TextStyle(
                  color: AppColors.warmWhite,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    initialValue: workout.name,
                    maxLength: 100,
                    textCapitalization: TextCapitalization.sentences,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                    decoration: const InputDecoration(
                      hintText: 'Nazwa treningu',
                      counterText: '',
                      filled: false,
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(vertical: 4),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: AppColors.sageMid),
                      ),
                    ),
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Podaj nazwę treningu'
                        : null,
                    onChanged: onNameChanged,
                  ),
                  Text(
                    _summary,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            PopupMenuButton<String>(
              tooltip: 'Opcje treningu',
              icon: const Icon(
                Icons.more_vert_rounded,
                color: AppColors.textSecondary,
              ),
              onSelected: (_) => onRemove(),
              itemBuilder: (_) => const [
                PopupMenuItem(
                  value: 'remove',
                  child: ListTile(
                    leading: Icon(
                      Icons.delete_outline_rounded,
                      color: AppColors.blushDark,
                    ),
                    title: Text('Usuń trening'),
                  ),
                ),
              ],
            ),
            AnimatedRotation(
              turns: expanded ? 0.5 : 0,
              duration: const Duration(milliseconds: 220),
              child: const Icon(
                Icons.expand_more_rounded,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(width: 10),
          ],
        ),
      ),
    );
  }
}
