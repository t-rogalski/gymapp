import 'package:flutter/material.dart';

import '../../domain/plan_volume.dart';
import '../volume_labels.dart';
import 'muscle_detail_sheet.dart';
import 'muscle_row.dart';
import 'volume_cell.dart';

typedef _M = VolumeMatrixMetrics;

/// Muscle x session heatmap. Muscle names (left) and the weekly summary
/// (right) stay pinned; session columns scroll horizontally.
class VolumeMatrix extends StatelessWidget {
  const VolumeMatrix({required this.volume, super.key});

  final PlanVolume volume;

  @override
  Widget build(BuildContext context) {
    final groups = volume.byGroup;
    final labelStyle = Theme.of(context).textTheme.labelSmall;
    final divider = Theme.of(context).dividerColor.withValues(alpha: 0.4);

    Widget column({
      required Widget header,
      required Widget Function(String group) groupHeader,
      required Widget Function(String muscle, MuscleVolume volume) row,
    }) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: _M.headerHeight, child: header),
        for (final group in groups.entries) ...[
          Container(
            height: _M.groupHeaderHeight,
            alignment: Alignment.bottomLeft,
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: divider)),
            ),
            child: groupHeader(group.key),
          ),
          for (final entry in group.value) row(entry.key, entry.value),
        ],
      ],
    );

    void open(String muscle, MuscleVolume muscleVolume) =>
        showMuscleDetailSheet(
          context,
          muscle: muscle,
          volume: muscleVolume,
          sessions: volume.sessions,
        );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: _M.nameWidth,
          child: column(
            header: Align(
              alignment: Alignment.centerLeft,
              child: Text('MIĘSIEŃ', style: labelStyle),
            ),
            groupHeader: (group) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                muscleGroupLabel(group).toUpperCase(),
                style: labelStyle,
              ),
            ),
            row: (muscle, data) =>
                MuscleNameCell(muscle: muscle, onTap: () => open(muscle, data)),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: column(
              header: Row(
                children: [
                  for (final session in volume.sessions)
                    SizedBox(
                      width: VolumeCell.width,
                      child: Text(
                        session.name,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: labelStyle?.copyWith(letterSpacing: 0.2),
                      ),
                    ),
                ],
              ),
              groupHeader: (_) =>
                  SizedBox(width: volume.sessions.length * VolumeCell.width),
              row: (muscle, data) => MuscleRow(
                volume: data,
                sessions: volume.sessions,
                onTap: () => open(muscle, data),
              ),
            ),
          ),
        ),
        SizedBox(
          width: _M.weekWidth,
          child: column(
            header: Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text('TYDZIEŃ', style: labelStyle),
              ),
            ),
            groupHeader: (_) => const SizedBox.shrink(),
            row: (muscle, data) =>
                WeekSummaryCell(volume: data, onTap: () => open(muscle, data)),
          ),
        ),
      ],
    );
  }
}
