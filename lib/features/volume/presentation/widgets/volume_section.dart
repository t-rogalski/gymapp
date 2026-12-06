import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/volume_provider.dart';
import 'volume_card.dart';

/// "Objętość tygodniowa" card shown under a saved plan's workouts.
class VolumeSection extends ConsumerWidget {
  const VolumeSection({required this.planId, super.key});

  final int planId;

  @override
  Widget build(BuildContext context, WidgetRef ref) => VolumeCard(
    title: 'Objętość tygodniowa',
    volume: ref.watch(planVolumeProvider(planId)),
    onRetry: () => ref.invalidate(planVolumeProvider(planId)),
  );
}
