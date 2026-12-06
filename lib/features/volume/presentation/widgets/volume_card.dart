import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/plan_volume.dart';
import 'volume_legend.dart';
import 'volume_matrix.dart';
import 'volume_skeleton.dart';
import 'volume_state_views.dart';
import 'volume_summary.dart';

/// Card rendering any volume source: loading skeleton, error with retry,
/// empty state (`null` or no reps) or summary + matrix + legend.
class VolumeCard extends StatelessWidget {
  const VolumeCard({
    required this.volume,
    required this.onRetry,
    required this.title,
    this.subtitle = 'Powtórzenia na mięsień w każdej sesji',
    super.key,
  });

  final AsyncValue<PlanVolume?> volume;
  final VoidCallback onRetry;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(top: 8),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 12, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title.toUpperCase(), style: theme.textTheme.labelSmall),
            const SizedBox(height: 4),
            Text(subtitle, style: theme.textTheme.titleMedium),
            const SizedBox(height: 12),
            // Keep the previous matrix while refreshing so colors animate.
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: volume.when(
                skipLoadingOnRefresh: true,
                skipLoadingOnReload: true,
                data: _content,
                error: (_, _) => VolumeErrorView(
                  key: const ValueKey('error'),
                  onRetry: onRetry,
                ),
                loading: () => const VolumeSkeleton(key: ValueKey('loading')),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _content(PlanVolume? volume) {
    if (volume == null || volume.isEmpty) {
      return const VolumeEmptyView(key: ValueKey('empty'));
    }
    return Column(
      key: const ValueKey('content'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        VolumeSummary(volume: volume),
        const SizedBox(height: 12),
        VolumeMatrix(volume: volume),
        const SizedBox(height: 16),
        const VolumeLegend(),
      ],
    );
  }
}
