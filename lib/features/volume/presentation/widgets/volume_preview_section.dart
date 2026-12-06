import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../training/domain/training_models.dart';
import '../providers/volume_preview_provider.dart';
import 'volume_card.dart';

/// Live volume preview for the plan editor; recalculates (debounced)
/// whenever the edited workouts change. Nothing is saved.
class VolumePreviewSection extends ConsumerStatefulWidget {
  const VolumePreviewSection({required this.workouts, super.key});

  final List<WorkoutDraft> workouts;

  @override
  ConsumerState<VolumePreviewSection> createState() =>
      _VolumePreviewSectionState();
}

class _VolumePreviewSectionState extends ConsumerState<VolumePreviewSection> {
  @override
  void initState() {
    super.initState();
    _schedule();
  }

  @override
  void didUpdateWidget(VolumePreviewSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!listEquals(oldWidget.workouts, widget.workouts)) _schedule();
  }

  void _schedule() {
    final workouts = List.of(widget.workouts);
    // Providers must not be modified during build.
    Future.microtask(() {
      if (mounted) ref.read(volumePreviewProvider.notifier).schedule(workouts);
    });
  }

  @override
  Widget build(BuildContext context) => VolumeCard(
    title: 'Podgląd objętości',
    subtitle: 'Aktualizuje się na bieżąco podczas edycji',
    volume: ref.watch(volumePreviewProvider),
    onRetry: () => ref.read(volumePreviewProvider.notifier).retry(),
  );
}
