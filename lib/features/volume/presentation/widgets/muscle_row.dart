import 'package:flutter/material.dart';

import '../../../../core/theme/volume_colors.dart';
import '../../domain/plan_volume.dart';
import '../volume_labels.dart';
import 'volume_cell.dart';

/// Shared sizes so the pinned and scrolling parts of a row stay aligned.
abstract final class VolumeMatrixMetrics {
  static const rowHeight = 44.0;
  static const headerHeight = 40.0;
  static const groupHeaderHeight = 30.0;
  static const nameWidth = 108.0;
  static const weekWidth = 100.0;
}

/// Pinned left part of a muscle row.
class MuscleNameCell extends StatelessWidget {
  const MuscleNameCell({required this.muscle, required this.onTap, super.key});

  final String muscle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: SizedBox(
      height: VolumeMatrixMetrics.rowHeight,
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          muscleShortLabel(muscle),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    ),
  );
}

/// Scrolling middle part of a muscle row: one [VolumeCell] per session.
class MuscleRow extends StatelessWidget {
  const MuscleRow({
    required this.volume,
    required this.sessions,
    required this.onTap,
    super.key,
  });

  final MuscleVolume volume;
  final List<VolumeSession> sessions;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bySession = {
      for (final entry in volume.perSession) entry.sessionId: entry,
    };
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        height: VolumeMatrixMetrics.rowHeight,
        child: Row(
          children: [
            for (final session in sessions)
              SizedBox(
                width: VolumeCell.width,
                child: Center(child: VolumeCell(volume: bySession[session.id])),
              ),
          ],
        ),
      ),
    );
  }
}

/// Pinned right part: weekly reps, frequency dots and a text status label.
class WeekSummaryCell extends StatelessWidget {
  const WeekSummaryCell({required this.volume, required this.onTap, super.key});

  final MuscleVolume volume;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = VolumeColors.of(context);
    final statusColor = colors.statusColor(volume.status);
    final dots = volume.frequency > volume.target.freqMax
        ? volume.frequency
        : volume.target.freqMax;
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        height: VolumeMatrixMetrics.rowHeight,
        child: Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  Text(
                    formatReps(volume.weeklyReps.roundToDouble()),
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
                  const SizedBox(width: 6),
                  for (var index = 0; index < dots; index++)
                    Padding(
                      padding: const EdgeInsets.only(right: 3),
                      child: Icon(
                        Icons.circle,
                        size: 6,
                        color: index < volume.frequency
                            ? statusColor
                            : colors.untrained,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                volumeStatusLabel(volume.status),
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: volume.status == VolumeStatus.ok
                      ? colors.okStrong
                      : Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
