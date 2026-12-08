abstract final class ExerciseLabelMapper {
  static const _equipmentLabels = {
    'barbell': 'sztanga',
    'dumbbell': 'hantle',
    'cable': 'wyciąg',
    'machine': 'maszyna',
    'smith_machine': 'suwnica Smitha',
    'kettlebell': 'odważnik kettlebell',
    'resistance_band': 'guma oporowa',
    'pull_up_bar': 'drążek do podciągania',
    'dip_bar': 'poręcze',
    'trx': 'TRX',
    'bodyweight': 'masa ciała',
  };

  static const _muscleLabels = {
    'abs': 'mięśnie brzucha',
    'adductors': 'przywodziciele uda',
    'biceps': 'biceps',
    'back': 'plecy',
    'calves': 'łydki',
    'chest': 'klatka piersiowa',
    'forearms': 'przedramiona',
    'front_delt': 'przedni akton barków',
    'glutes': 'pośladki',
    'hamstrings': 'mięsień dwugłowy uda',
    'lateral_delt': 'boczny akton barków',
    'quads': 'mięsień czworogłowy uda',
    'rear_delt': 'tylny akton barków',
    'traps': 'mięsień czworoboczny',
    'triceps': 'triceps',
  };

  static String equipmentLabel(String value) =>
      _equipmentLabels[value] ?? value;

  static String muscleLabel(String value) => _muscleLabels[value] ?? value;
}
