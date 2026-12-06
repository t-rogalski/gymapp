import 'package:flutter/material.dart';

import '../../features/volume/domain/plan_volume.dart';
import 'app_colors.dart';

/// Palette for the volume heatmap. Registered on the app theme; widgets read
/// it via [VolumeColors.of] and never hardcode colors.
@immutable
class VolumeColors extends ThemeExtension<VolumeColors> {
  const VolumeColors({
    required this.lowWeak,
    required this.lowStrong,
    required this.okWeak,
    required this.okStrong,
    required this.highWeak,
    required this.highStrong,
    required this.untrained,
    required this.track,
  });

  final Color lowWeak;
  final Color lowStrong;
  final Color okWeak;
  final Color okStrong;
  final Color highWeak;
  final Color highStrong;
  final Color untrained;
  final Color track;

  static const light = VolumeColors(
    lowWeak: Color(0xFFE3EEF4),
    lowStrong: AppColors.sky,
    okWeak: AppColors.sage,
    okStrong: AppColors.sageDark,
    highWeak: Color(0xFFF2C29B),
    highStrong: Color(0xFFD9705F),
    untrained: AppColors.creamDark,
    track: AppColors.creamDark,
  );

  static const dark = VolumeColors(
    lowWeak: Color(0xFF2A3640),
    lowStrong: Color(0xFF4F7489),
    okWeak: Color(0xFF3F5A3B),
    okStrong: Color(0xFF7FA878),
    highWeak: Color(0xFF8A5A3A),
    highStrong: Color(0xFFC0584A),
    untrained: Color(0xFF3A3633),
    track: Color(0xFF2E2A27),
  );

  static VolumeColors of(BuildContext context) {
    final theme = Theme.of(context);
    return theme.extension<VolumeColors>() ??
        (theme.brightness == Brightness.dark ? dark : light);
  }

  /// Status picks the hue, intensity (reps / ideal) its strength.
  Color cellColor(VolumeStatus status, double intensity) => switch (status) {
    VolumeStatus.low => Color.lerp(lowWeak, lowStrong, intensity.clamp(0, 1))!,
    VolumeStatus.ok => Color.lerp(
      okWeak,
      okStrong,
      ((intensity - 0.7) / 0.6).clamp(0, 1),
    )!,
    VolumeStatus.high => Color.lerp(
      highWeak,
      highStrong,
      ((intensity - 1.27) / 0.5).clamp(0, 1),
    )!,
    VolumeStatus.unknown => untrained,
  };

  Color statusColor(VolumeStatus status) => switch (status) {
    VolumeStatus.low => lowStrong,
    VolumeStatus.ok => okStrong,
    VolumeStatus.high => highStrong,
    VolumeStatus.unknown => untrained,
  };

  static Color foregroundOn(Color background) =>
      ThemeData.estimateBrightnessForColor(background) == Brightness.dark
      ? Colors.white
      : AppColors.textPrimary;

  @override
  VolumeColors copyWith({
    Color? lowWeak,
    Color? lowStrong,
    Color? okWeak,
    Color? okStrong,
    Color? highWeak,
    Color? highStrong,
    Color? untrained,
    Color? track,
  }) => VolumeColors(
    lowWeak: lowWeak ?? this.lowWeak,
    lowStrong: lowStrong ?? this.lowStrong,
    okWeak: okWeak ?? this.okWeak,
    okStrong: okStrong ?? this.okStrong,
    highWeak: highWeak ?? this.highWeak,
    highStrong: highStrong ?? this.highStrong,
    untrained: untrained ?? this.untrained,
    track: track ?? this.track,
  );

  @override
  VolumeColors lerp(VolumeColors? other, double t) {
    if (other == null) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return VolumeColors(
      lowWeak: mix(lowWeak, other.lowWeak),
      lowStrong: mix(lowStrong, other.lowStrong),
      okWeak: mix(okWeak, other.okWeak),
      okStrong: mix(okStrong, other.okStrong),
      highWeak: mix(highWeak, other.highWeak),
      highStrong: mix(highStrong, other.highStrong),
      untrained: mix(untrained, other.untrained),
      track: mix(track, other.track),
    );
  }
}
