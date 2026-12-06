import 'package:flutter/material.dart';

import '../../../../core/theme/volume_colors.dart';
import '../../domain/plan_volume.dart';
import '../volume_labels.dart';

/// One muscle x session tile: colored reps, or a muted dot when the session
/// does not train the muscle (below the counting threshold).
class VolumeCell extends StatelessWidget {
  const VolumeCell({required this.volume, super.key});

  static const width = 52.0;
  static const height = 36.0;

  final SessionVolume? volume;

  @override
  Widget build(BuildContext context) {
    final colors = VolumeColors.of(context);
    final entry = volume;
    final trained = entry != null && entry.trained;
    final background = trained
        ? colors.cellColor(entry.status, entry.intensity)
        : Colors.transparent;
    return Semantics(
      label: trained
          ? '${formatReps(entry.reps)} powtórzeń, '
                '${volumeStatusLabel(entry.status)}'
          : 'nie trenowany',
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOut,
        width: width - 6,
        height: height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(10),
        ),
        child: trained
            ? Text(
                formatReps(entry.reps.roundToDouble()),
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: VolumeColors.foregroundOn(background),
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              )
            : DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.untrained,
                  shape: BoxShape.circle,
                ),
                child: const SizedBox(width: 8, height: 8),
              ),
      ),
    );
  }
}
