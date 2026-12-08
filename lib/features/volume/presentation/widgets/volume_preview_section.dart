import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../training/domain/training_models.dart';
import '../providers/volume_preview_provider.dart';
import 'volume_card.dart';

/// Live volume preview for the plan editor; recalculates (debounced)
/// whenever the edited workouts change. Nothing is saved.
class VolumePreviewSection extends ConsumerStatefulWidget {
  const VolumePreviewSection({
    required this.workouts,
    this.goal,
    this.experienceLevel,
    this.title = 'Podgląd objętości',
    this.subtitle = 'Aktualizuje się na bieżąco podczas edycji',
    super.key,
  });

  final List<WorkoutDraft> workouts;

  /// Overrides the user's goal for the volume targets (generator preview).
  final String? goal;

  /// Overrides the user's level for the volume targets (generated or
  /// edited plan: the plan's own level).
  final String? experienceLevel;
  final String title;
  final String subtitle;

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
    if (!listEquals(oldWidget.workouts, widget.workouts) ||
        oldWidget.goal != widget.goal ||
        oldWidget.experienceLevel != widget.experienceLevel) {
      _schedule();
    }
  }

  void _schedule() {
    final workouts = List.of(widget.workouts);
    final goal = widget.goal;
    final level = widget.experienceLevel;
    // Providers must not be modified during build.
    Future.microtask(() {
      if (mounted) {
        ref
            .read(volumePreviewProvider.notifier)
            .schedule(workouts, goal: goal, experienceLevel: level);
      }
    });
  }

  @override
  Widget build(BuildContext context) => VolumeCard(
    title: widget.title,
    subtitle: widget.subtitle,
    volume: ref.watch(volumePreviewProvider),
    onRetry: () => ref.read(volumePreviewProvider.notifier).retry(),
  );
}
