import 'package:flutter/material.dart';

import '../../../../core/theme/volume_colors.dart';
import '../../domain/plan_volume.dart';

/// Horizontal bar with the recommended range highlighted and a marker for
/// the actual value, e.g. 40-70 reps with the session's 55.
class TargetRangeBar extends StatelessWidget {
  const TargetRangeBar({
    required this.value,
    required this.target,
    required this.status,
    super.key,
  });

  final double value;
  final MuscleTarget target;
  final VolumeStatus status;

  @override
  Widget build(BuildContext context) {
    final colors = VolumeColors.of(context);
    final scaleMax = [
      target.sessionMax * 1.3,
      value * 1.05,
      1.0,
    ].reduce((a, b) => a > b ? a : b);
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        double x(double reps) => (reps / scaleMax).clamp(0, 1) * width;
        return SizedBox(
          height: 16,
          child: Stack(
            alignment: Alignment.centerLeft,
            children: [
              _bar(left: 0, width: width, color: colors.track),
              _bar(
                left: x(target.sessionMin),
                width: x(target.sessionMax) - x(target.sessionMin),
                color: colors.okWeak,
              ),
              Positioned(
                left: x(target.sessionIdeal) - 1,
                child: Container(width: 2, height: 12, color: colors.okStrong),
              ),
              AnimatedPositioned(
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeOut,
                left: (x(value) - 7).clamp(0, width - 14),
                child: Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: colors.statusColor(status),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Theme.of(context).colorScheme.surface,
                      width: 2,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _bar({
    required double left,
    required double width,
    required Color color,
  }) => Positioned(
    left: left,
    child: Container(
      width: width.clamp(0, double.infinity),
      height: 6,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(3),
      ),
    ),
  );
}
