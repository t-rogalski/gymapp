import 'package:flutter/material.dart';

import '../../../../core/theme/volume_colors.dart';
import '../../domain/plan_volume.dart';
import '../volume_labels.dart';

/// Explains cell colors and how sets are counted.
class VolumeLegend extends StatelessWidget {
  const VolumeLegend({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = VolumeColors.of(context);
    final textStyle = Theme.of(context).textTheme.bodySmall;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 14,
          runSpacing: 8,
          children: [
            for (final status in const [
              VolumeStatus.low,
              VolumeStatus.ok,
              VolumeStatus.high,
            ])
              _LegendItem(
                swatch: _Swatch(color: colors.statusColor(status)),
                label: volumeStatusLabel(status),
              ),
            _LegendItem(
              swatch: _Swatch(color: colors.untrained, circle: true),
              label: 'Nie trenowany',
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'Liczby to serie na sesję: seria ćwiczenia bezpośredniego liczy '
          'się jako 1, pośredniego (mięsień pomocniczy) jako 0,5. Cel: '
          '10–20 serii na mięsień w tygodniu. Ciemniejszy kolor = bliżej '
          'górnej granicy. Kropki w kolumnie „Tydzień” to liczba sesji, '
          'które trenują mięsień.',
          style: textStyle,
        ),
      ],
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.swatch, required this.label});

  final Widget swatch;
  final String label;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      swatch,
      const SizedBox(width: 6),
      Text(label, style: Theme.of(context).textTheme.bodySmall),
    ],
  );
}

class _Swatch extends StatelessWidget {
  const _Swatch({required this.color, this.circle = false});

  final Color color;
  final bool circle;

  @override
  Widget build(BuildContext context) => Container(
    width: circle ? 8 : 14,
    height: circle ? 8 : 14,
    decoration: BoxDecoration(
      color: color,
      shape: circle ? BoxShape.circle : BoxShape.rectangle,
      borderRadius: circle ? null : BorderRadius.circular(4),
    ),
  );
}
