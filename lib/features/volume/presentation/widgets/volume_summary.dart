import 'package:flutter/material.dart';

import '../../../../core/theme/volume_colors.dart';
import '../../domain/plan_volume.dart';
import '../volume_labels.dart';

/// Headline counts ("3 mięśnie poniżej zalecenia") plus backend warnings.
class VolumeSummary extends StatelessWidget {
  const VolumeSummary({required this.volume, super.key});

  final PlanVolume volume;

  @override
  Widget build(BuildContext context) {
    final colors = VolumeColors.of(context);
    final low = volume.countWithStatus(VolumeStatus.low);
    final high = volume.countWithStatus(VolumeStatus.high);
    final ok = volume.countWithStatus(VolumeStatus.ok);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _SummaryChip(
              color: colors.okStrong,
              label: '$ok ${_muscles(ok)} w normie',
            ),
            if (low > 0)
              _SummaryChip(
                color: colors.lowStrong,
                label: '$low ${_muscles(low)} poniżej zalecenia',
              ),
            if (high > 0)
              _SummaryChip(
                color: colors.highStrong,
                label: '$high ${_muscles(high)} powyżej zalecenia',
              ),
          ],
        ),
        if (volume.warnings.isNotEmpty)
          Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              tilePadding: EdgeInsets.zero,
              childrenPadding: const EdgeInsets.only(bottom: 8),
              leading: Icon(Icons.info_outline, color: colors.highStrong),
              title: Text('Uwagi (${volume.warnings.length})'),
              children: [
                for (final warning in volume.warnings)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    title: Text(muscleShortLabel(warning.muscle)),
                    subtitle: Text(warning.message),
                  ),
              ],
            ),
          ),
      ],
    );
  }

  static String _muscles(int count) {
    if (count == 1) return 'mięsień';
    final lastDigit = count % 10;
    final lastTwo = count % 100;
    final few =
        lastDigit >= 2 && lastDigit <= 4 && (lastTwo < 12 || lastTwo > 14);
    return few ? 'mięśnie' : 'mięśni';
  }
}

class _SummaryChip extends StatelessWidget {
  const _SummaryChip({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.16),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.circle, size: 8, color: color),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
