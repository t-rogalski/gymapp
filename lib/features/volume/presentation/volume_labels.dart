import '../domain/plan_volume.dart';

/// Short Polish muscle names for the compact volume matrix.
const _muscleShortLabels = {
  'chest': 'Klatka',
  'front_delt': 'Bark przedni',
  'lateral_delt': 'Bark boczny',
  'rear_delt': 'Bark tylny',
  'lats': 'Najszerszy',
  'upper_back': 'Górne plecy',
  'traps': 'Kapturowy',
  'lower_back': 'Prostowniki',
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

/// Formats a reps value without a trailing ".0".
String formatReps(double reps) => reps == reps.roundToDouble()
    ? reps.toInt().toString()
    : reps.toStringAsFixed(1);
