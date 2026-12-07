import 'package:flutter/material.dart';

import '../../../../core/theme/volume_colors.dart';
import '../../domain/plan_volume.dart';
import '../volume_labels.dart';

/// Pinned left part of a group header row: the group name on one line and,
/// for groups with a backend total (back), an info button explaining it.
class GroupNameHeader extends StatelessWidget {
  const GroupNameHeader({required this.group, this.total, super.key});

  final String group;
  final GroupVolume? total;

  @override
  Widget build(BuildContext context) {
    final labelStyle = Theme.of(context).textTheme.labelSmall;
    final total = this.total;
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // One line only: long names (e.g. chest) shrink to fit the
          // pinned column instead of wrapping and being clipped.
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.bottomLeft,
              child: Text(
                muscleGroupLabel(group).toUpperCase(),
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.ellipsis,
                style: labelStyle,
              ),
            ),
          ),
          if (total != null) _GroupInfoButton(group: group, total: total),
        ],
      ),
    );
  }
}

class _GroupInfoButton extends StatelessWidget {
  const _GroupInfoButton({required this.group, required this.total});

  final String group;
  final GroupVolume total;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onSurfaceVariant;
    return Tooltip(
      message: 'Jak liczymy sumę dla grupy',
      child: InkResponse(
        radius: 16,
        onTap: () => showGroupTotalInfo(context, group: group, total: total),
        child: Padding(
          padding: const EdgeInsets.only(left: 4),
          child: Icon(Icons.info_outline, size: 14, color: color),
        ),
      ),
    );
  }
}

/// Pinned right part of a group header row: the group's weekly total.
class GroupWeekHeader extends StatelessWidget {
  const GroupWeekHeader({required this.total, super.key});

  final GroupVolume total;

  @override
  Widget build(BuildContext context) {
    final colors = VolumeColors.of(context);
    final ok = total.status == VolumeStatus.ok;
    return Padding(
      padding: const EdgeInsets.only(left: 10, bottom: 4),
      child: Align(
        alignment: Alignment.bottomLeft,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            '${setsLabel(total.weeklySets)} · '
            '${volumeStatusLabel(total.status)}',
            maxLines: 1,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: ok
                  ? colors.okStrong
                  : Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}

Future<void> showGroupTotalInfo(
  BuildContext context, {
  required String group,
  required GroupVolume total,
}) {
  final target = total.target;
  return showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      icon: const Icon(Icons.info_outline),
      title: Text('Suma serii: ${muscleGroupLabel(group).toLowerCase()}'),
      content: Text(
        'Suma dla pleców nie jest prostym dodaniem wierszy (Najszerszy + '
        'Górne plecy + Kapturowy). Każde ćwiczenie wielostawowe (np. '
        'wiosłowanie) liczymy dla całych pleców tylko raz — według '
        'najwyższego zaangażowania w danym ruchu, aby uniknąć podwójnego '
        'naliczania tych samych serii.\n\n'
        'W tym planie: ${setsLabel(total.weeklySets)} w tygodniu '
        '(cel ${formatSets(target.weeklyMin)}–${formatSets(target.weeklyMax)}).',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Rozumiem'),
        ),
      ],
    ),
  );
}
