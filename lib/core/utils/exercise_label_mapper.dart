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
    'calves': 'łydki',
    'chest': 'klatka piersiowa',
    'forearms': 'przedramiona',
    'front_delt': 'przedni akton barków',
    'glutes': 'pośladki',
    'hamstrings': 'mięsień dwugłowy uda',
    'lats': 'mięsień najszerszy grzbietu',
    'lateral_delt': 'boczny akton barków',
    'lower_back': 'dolna część pleców',
    'quads': 'mięsień czworogłowy uda',
    'rear_delt': 'tylny akton barków',
    'traps': 'mięsień czworoboczny',
    'triceps': 'triceps',
    'upper_back': 'górna część pleców',
  };

  static String equipmentLabel(String value) =>
      _equipmentLabels[value] ?? value;

  static String muscleLabel(String value) => _muscleLabels[value] ?? value;
}
