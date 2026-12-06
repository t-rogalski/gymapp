// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'schedule_day.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ScheduleDay _$ScheduleDayFromJson(Map<String, dynamic> json) {
  return _ScheduleDay.fromJson(json);
}

/// @nodoc
mixin _$ScheduleDay {
  @JsonKey(name: 'day_of_week')
  int get dayOfWeek => throw _privateConstructorUsedError;
  @JsonKey(name: 'workout_name')
  String? get workoutName => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_rest')
  bool get isRest => throw _privateConstructorUsedError;

  /// Serializes this ScheduleDay to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ScheduleDay
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ScheduleDayCopyWith<ScheduleDay> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ScheduleDayCopyWith<$Res> {
  factory $ScheduleDayCopyWith(
    ScheduleDay value,
    $Res Function(ScheduleDay) then,
  ) = _$ScheduleDayCopyWithImpl<$Res, ScheduleDay>;
  @useResult
  $Res call({
    @JsonKey(name: 'day_of_week') int dayOfWeek,
    @JsonKey(name: 'workout_name') String? workoutName,
    @JsonKey(name: 'is_rest') bool isRest,
  });
}

/// @nodoc
class _$ScheduleDayCopyWithImpl<$Res, $Val extends ScheduleDay>
    implements $ScheduleDayCopyWith<$Res> {
  _$ScheduleDayCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ScheduleDay
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dayOfWeek = null,
    Object? workoutName = freezed,
    Object? isRest = null,
  }) {
    return _then(
      _value.copyWith(
            dayOfWeek: null == dayOfWeek
                ? _value.dayOfWeek
                : dayOfWeek // ignore: cast_nullable_to_non_nullable
                      as int,
            workoutName: freezed == workoutName
                ? _value.workoutName
                : workoutName // ignore: cast_nullable_to_non_nullable
                      as String?,
            isRest: null == isRest
                ? _value.isRest
                : isRest // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ScheduleDayImplCopyWith<$Res>
    implements $ScheduleDayCopyWith<$Res> {
  factory _$$ScheduleDayImplCopyWith(
    _$ScheduleDayImpl value,
    $Res Function(_$ScheduleDayImpl) then,
  ) = __$$ScheduleDayImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'day_of_week') int dayOfWeek,
    @JsonKey(name: 'workout_name') String? workoutName,
    @JsonKey(name: 'is_rest') bool isRest,
  });
}

/// @nodoc
class __$$ScheduleDayImplCopyWithImpl<$Res>
    extends _$ScheduleDayCopyWithImpl<$Res, _$ScheduleDayImpl>
    implements _$$ScheduleDayImplCopyWith<$Res> {
  __$$ScheduleDayImplCopyWithImpl(
    _$ScheduleDayImpl _value,
    $Res Function(_$ScheduleDayImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ScheduleDay
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dayOfWeek = null,
    Object? workoutName = freezed,
    Object? isRest = null,
  }) {
    return _then(
      _$ScheduleDayImpl(
        dayOfWeek: null == dayOfWeek
            ? _value.dayOfWeek
            : dayOfWeek // ignore: cast_nullable_to_non_nullable
                  as int,
        workoutName: freezed == workoutName
            ? _value.workoutName
            : workoutName // ignore: cast_nullable_to_non_nullable
                  as String?,
        isRest: null == isRest
            ? _value.isRest
            : isRest // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ScheduleDayImpl implements _ScheduleDay {
  const _$ScheduleDayImpl({
    @JsonKey(name: 'day_of_week') required this.dayOfWeek,
    @JsonKey(name: 'workout_name') this.workoutName,
    @JsonKey(name: 'is_rest') required this.isRest,
  });

  factory _$ScheduleDayImpl.fromJson(Map<String, dynamic> json) =>
      _$$ScheduleDayImplFromJson(json);

  @override
  @JsonKey(name: 'day_of_week')
  final int dayOfWeek;
  @override
  @JsonKey(name: 'workout_name')
  final String? workoutName;
  @override
  @JsonKey(name: 'is_rest')
  final bool isRest;

  @override
  String toString() {
    return 'ScheduleDay(dayOfWeek: $dayOfWeek, workoutName: $workoutName, isRest: $isRest)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ScheduleDayImpl &&
            (identical(other.dayOfWeek, dayOfWeek) ||
                other.dayOfWeek == dayOfWeek) &&
            (identical(other.workoutName, workoutName) ||
                other.workoutName == workoutName) &&
            (identical(other.isRest, isRest) || other.isRest == isRest));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, dayOfWeek, workoutName, isRest);

  /// Create a copy of ScheduleDay
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ScheduleDayImplCopyWith<_$ScheduleDayImpl> get copyWith =>
      __$$ScheduleDayImplCopyWithImpl<_$ScheduleDayImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ScheduleDayImplToJson(this);
  }
}

abstract class _ScheduleDay implements ScheduleDay {
  const factory _ScheduleDay({
    @JsonKey(name: 'day_of_week') required final int dayOfWeek,
    @JsonKey(name: 'workout_name') final String? workoutName,
    @JsonKey(name: 'is_rest') required final bool isRest,
  }) = _$ScheduleDayImpl;

  factory _ScheduleDay.fromJson(Map<String, dynamic> json) =
      _$ScheduleDayImpl.fromJson;

  @override
  @JsonKey(name: 'day_of_week')
  int get dayOfWeek;
  @override
  @JsonKey(name: 'workout_name')
  String? get workoutName;
  @override
  @JsonKey(name: 'is_rest')
  bool get isRest;

  /// Create a copy of ScheduleDay
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ScheduleDayImplCopyWith<_$ScheduleDayImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
