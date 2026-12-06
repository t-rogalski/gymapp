import 'package:flutter/material.dart';

import '../../../../core/theme/volume_colors.dart';

/// Pulsing placeholder shown while the volume is loading.
class VolumeSkeleton extends StatefulWidget {
  const VolumeSkeleton({super.key});

  @override
  State<VolumeSkeleton> createState() => _VolumeSkeletonState();
}

class _VolumeSkeletonState extends State<VolumeSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = VolumeColors.of(context).track;
    return FadeTransition(
      opacity: Tween(begin: 0.45, end: 1.0).animate(_controller),
      child: Semantics(
        label: 'Ładowanie objętości',
        child: Column(
          children: [
            _box(color, height: 18, widthFactor: 0.5),
            for (var row = 0; row < 6; row++)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Row(
                  children: [
                    Expanded(flex: 2, child: _box(color, height: 28)),
                    for (var cell = 0; cell < 4; cell++) ...[
                      const SizedBox(width: 6),
                      Expanded(child: _box(color, height: 28)),
                    ],
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _box(Color color, {required double height, double widthFactor = 1}) =>
      FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: widthFactor,
        child: Container(
          height: height,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      );
}
