import 'package:flutter/material.dart';

import '../../../../core/theme/volume_colors.dart';
import '../../../../core/utils/exercise_label_mapper.dart';
import '../../domain/plan_volume.dart';
import '../volume_labels.dart';
import 'target_range_bar.dart';

Future<void> showMuscleDetailSheet(
  BuildContext context, {
  required String muscle,
  required MuscleVolume volume,
  required List<VolumeSession> sessions,
}) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (_) =>
      MuscleDetailSheet(muscle: muscle, volume: volume, sessions: sessions),
);

/// Target, per-session results with range bars and exercise contributions.
class MuscleDetailSheet extends StatelessWidget {
  const MuscleDetailSheet({
    required this.muscle,
    required this.volume,
    required this.sessions,
    super.key,
  });

  final String muscle;
  final MuscleVolume volume;
  final List<VolumeSession> sessions;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final target = volume.target;
    final statusColor = VolumeColors.of(context).statusColor(volume.status);
    final bySession = {for (final e in volume.perSession) e.sessionId: e};
    String reps(double value) => formatReps(value);
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      maxChildSize: 0.92,
      builder: (context, controller) => ListView(
        controller: controller,
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  ExerciseLabelMapper.muscleLabel(muscle),
                  style: theme.textTheme.titleLarge,
                ),
              ),
              Chip(
                label: Text(volumeStatusLabel(volume.status)),
                side: BorderSide(color: statusColor),
                visualDensity: VisualDensity.compact,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Cel: ${reps(target.sessionMin)}–${reps(target.sessionMax)} powt. '
            'na sesję (idealnie ${reps(target.sessionIdeal)}), '
            '${target.freqMin}–${target.freqMax} sesje w tygodniu.\n'
            'Tydzień: ${reps(volume.weeklyReps)} powt. w '
            '${volume.frequency} sesjach.',
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 20),
          Text('SESJE', style: theme.textTheme.labelSmall),
          for (final session in sessions) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: Text(session.name)),
                Text(
                  _sessionLabel(bySession[session.id]),
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: 6),
            TargetRangeBar(
              value: bySession[session.id]?.reps ?? 0,
              target: target,
              status: bySession[session.id]?.status ?? VolumeStatus.unknown,
            ),
          ],
          const SizedBox(height: 24),
          Text('WKŁAD ĆWICZEŃ', style: theme.textTheme.labelSmall),
          if (volume.contributions.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 12),
              child: Text(
                'Żadne ćwiczenie w planie nie angażuje tego mięśnia.',
              ),
            )
          else
            for (final contribution in volume.contributions)
              ListTile(
                contentPadding: EdgeInsets.zero,
                dense: true,
                title: Text(contribution.name),
                trailing: Text(
                  '${reps(contribution.reps)} powt.',
                  style: theme.textTheme.titleMedium,
                ),
              ),
        ],
      ),
    );
  }

  static String _sessionLabel(SessionVolume? entry) {
    if (entry == null || entry.reps == 0) return 'nie trenowany';
    final reps = '${formatReps(entry.reps)} powt.';
    return entry.trained ? reps : '$reps · poniżej progu';
  }
}
