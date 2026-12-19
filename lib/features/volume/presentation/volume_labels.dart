import '../domain/plan_volume.dart';

/// Short Polish muscle names for the compact volume matrix.
const _muscleShortLabels = {
  'chest': 'Klatka',
  'front_delt': 'Bark przedni',
  'lateral_delt': 'Bark boczny',
  'rear_delt': 'Bark tylny',
  'back': 'Plecy', // lats + upper + lower back
  'traps': 'Kaptury',
  'biceps': 'Biceps',
  'triceps': 'Triceps',
  'forearms': 'Przedramiona',
  'quads': 'Czworogłowe',
  'hamstrings': 'Dwugłowe uda',
  'glutes': 'Pośladki',
  'adductors': 'Przywodziciele',
  'calves': 'Łydki',
  'abs': 'Brzuch',
};

const _groupLabels = {
  'chest': 'Klatka piersiowa',
  'shoulders': 'Barki',
  'arms': 'Ramiona',
  'back': 'Plecy',
  'legs': 'Nogi',
  'core': 'Core',
};

String muscleShortLabel(String muscle) => _muscleShortLabels[muscle] ?? muscle;

String muscleGroupLabel(String group) => _groupLabels[group] ?? group;

String volumeStatusLabel(VolumeStatus status) => switch (status) {
  VolumeStatus.low => 'Za mało',
  VolumeStatus.ok => 'OK',
  VolumeStatus.high => 'Za dużo',
  VolumeStatus.unknown => '—',
};

/// "co najmniej 2 sesje w tygodniu"; empty when there is no minimum.
/// Frequency has no upper limit, so only the minimum is shown.
String frequencyGoalLabel(int minimum) {
  if (minimum <= 0) return '';
  final noun = switch (minimum) {
    1 => 'sesja',
    <= 4 => 'sesje',
    _ => 'sesji',
  };
  return 'co najmniej $minimum $noun w tygodniu';
}

/// Formats a sets value without a trailing ".0" (half sets stay visible).
String formatSets(double sets) => sets == sets.roundToDouble()
    ? sets.toInt().toString()
    : sets.toStringAsFixed(1);

/// "1 seria", "3 serie", "5 serii", "2.5 serii".
String setsLabel(double sets) {
  final text = formatSets(sets);
  if (sets != sets.roundToDouble()) return '$text serii';
  final value = sets.toInt();
  if (value == 1) return '$text seria';
  final lastTwo = value % 100;
  final few =
      value % 10 >= 2 && value % 10 <= 4 && (lastTwo < 12 || lastTwo > 14);
  return few ? '$text serie' : '$text serii';
}
