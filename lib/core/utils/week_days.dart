const weekDayShortLabels = ['Pon', 'Wt', 'Śr', 'Czw', 'Pt', 'Sob', 'Nd'];

/// Short Polish weekday label for Mon = 1 … Sun = 7.
String weekDayShortLabel(int dayOfWeek) =>
    dayOfWeek >= 1 && dayOfWeek <= weekDayShortLabels.length
    ? weekDayShortLabels[dayOfWeek - 1]
    : '—';
