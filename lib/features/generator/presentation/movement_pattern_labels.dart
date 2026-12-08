/// Polish labels for generator slot movement patterns.
const movementPatternLabels = {
  'squat': 'Przysiad',
  'hinge': 'Zawias biodrowy',
  'horizontal_push': 'Wyciskanie poziome',
  'horizontal_pull': 'Przyciąganie poziome',
  'vertical_push': 'Wyciskanie pionowe',
  'vertical_pull': 'Przyciąganie pionowe',
  'isolation_quads': 'Izolacja · czworogłowe',
  'isolation_hamstrings': 'Izolacja · dwugłowe uda',
  'isolation_chest': 'Izolacja · klatka',
  'isolation_back': 'Izolacja · plecy',
  'isolation_lateral_delt': 'Izolacja · boczne barki',
  'isolation_rear_delt': 'Izolacja · tylne barki',
  'isolation_biceps': 'Izolacja · biceps',
  'isolation_triceps': 'Izolacja · triceps',
  'calves': 'Łydki',
  'core': 'Core',
};

String movementPatternLabel(String pattern) =>
    movementPatternLabels[pattern] ?? pattern;
