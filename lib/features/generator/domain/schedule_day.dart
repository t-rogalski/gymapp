import 'package:freezed_annotation/freezed_annotation.dart';

export '../../../core/utils/week_days.dart';

part 'schedule_day.freezed.dart';
part 'schedule_day.g.dart';

/// One entry of the 7-day recommended week (Mon = 1 … Sun = 7).
@freezed
class ScheduleDay with _$ScheduleDay {
  const factory ScheduleDay({
    @JsonKey(name: 'day_of_week') required int dayOfWeek,
    @JsonKey(name: 'workout_name') String? workoutName,
    @JsonKey(name: 'is_rest') required bool isRest,
  }) = _ScheduleDay;

  factory ScheduleDay.fromJson(Map<String, dynamic> json) =>
      _$ScheduleDayFromJson(json);
}
