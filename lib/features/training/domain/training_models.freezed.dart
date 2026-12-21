// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'training_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TrainingPlanModel _$TrainingPlanModelFromJson(Map<String, dynamic> json) {
  return _TrainingPlanModel.fromJson(json);
}

/// @nodoc
mixin _$TrainingPlanModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'days_per_week')
  int get daysPerWeek => throw _privateConstructorUsedError;
  @JsonKey(name: 'experience_level')
  String get experienceLevel => throw _privateConstructorUsedError;

  /// `hypertrophy` or `strength`; drives the volume targets.
  String? get goal => throw _privateConstructorUsedError;
  @JsonKey(name: 'mesocycle_weeks')
  int? get mesocycleWeeks => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_generated')
  bool get isGenerated => throw _privateConstructorUsedError;
  @JsonKey(name: 'recommended_schedule')
  List<String?>? get recommendedSchedule => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_active')
  bool get isActive => throw _privateConstructorUsedError;

  /// Serializes this TrainingPlanModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TrainingPlanModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TrainingPlanModelCopyWith<TrainingPlanModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TrainingPlanModelCopyWith<$Res> {
  factory $TrainingPlanModelCopyWith(
    TrainingPlanModel value,
    $Res Function(TrainingPlanModel) then,
  ) = _$TrainingPlanModelCopyWithImpl<$Res, TrainingPlanModel>;
  @useResult
  $Res call({
    int id,
    String name,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'days_per_week') int daysPerWeek,
    @JsonKey(name: 'experience_level') String experienceLevel,
    String? goal,
    @JsonKey(name: 'mesocycle_weeks') int? mesocycleWeeks,
    @JsonKey(name: 'is_generated') bool isGenerated,
    @JsonKey(name: 'recommended_schedule') List<String?>? recommendedSchedule,
    @JsonKey(name: 'is_active') bool isActive,
  });
}

/// @nodoc
class _$TrainingPlanModelCopyWithImpl<$Res, $Val extends TrainingPlanModel>
    implements $TrainingPlanModelCopyWith<$Res> {
  _$TrainingPlanModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TrainingPlanModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? createdAt = freezed,
    Object? daysPerWeek = null,
    Object? experienceLevel = null,
    Object? goal = freezed,
    Object? mesocycleWeeks = freezed,
    Object? isGenerated = null,
    Object? recommendedSchedule = freezed,
    Object? isActive = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            daysPerWeek: null == daysPerWeek
                ? _value.daysPerWeek
                : daysPerWeek // ignore: cast_nullable_to_non_nullable
                      as int,
            experienceLevel: null == experienceLevel
                ? _value.experienceLevel
                : experienceLevel // ignore: cast_nullable_to_non_nullable
                      as String,
            goal: freezed == goal
                ? _value.goal
                : goal // ignore: cast_nullable_to_non_nullable
                      as String?,
            mesocycleWeeks: freezed == mesocycleWeeks
                ? _value.mesocycleWeeks
                : mesocycleWeeks // ignore: cast_nullable_to_non_nullable
                      as int?,
            isGenerated: null == isGenerated
                ? _value.isGenerated
                : isGenerated // ignore: cast_nullable_to_non_nullable
                      as bool,
            recommendedSchedule: freezed == recommendedSchedule
                ? _value.recommendedSchedule
                : recommendedSchedule // ignore: cast_nullable_to_non_nullable
                      as List<String?>?,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TrainingPlanModelImplCopyWith<$Res>
    implements $TrainingPlanModelCopyWith<$Res> {
  factory _$$TrainingPlanModelImplCopyWith(
    _$TrainingPlanModelImpl value,
    $Res Function(_$TrainingPlanModelImpl) then,
  ) = __$$TrainingPlanModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String name,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'days_per_week') int daysPerWeek,
    @JsonKey(name: 'experience_level') String experienceLevel,
    String? goal,
    @JsonKey(name: 'mesocycle_weeks') int? mesocycleWeeks,
    @JsonKey(name: 'is_generated') bool isGenerated,
    @JsonKey(name: 'recommended_schedule') List<String?>? recommendedSchedule,
    @JsonKey(name: 'is_active') bool isActive,
  });
}

/// @nodoc
class __$$TrainingPlanModelImplCopyWithImpl<$Res>
    extends _$TrainingPlanModelCopyWithImpl<$Res, _$TrainingPlanModelImpl>
    implements _$$TrainingPlanModelImplCopyWith<$Res> {
  __$$TrainingPlanModelImplCopyWithImpl(
    _$TrainingPlanModelImpl _value,
    $Res Function(_$TrainingPlanModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TrainingPlanModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? createdAt = freezed,
    Object? daysPerWeek = null,
    Object? experienceLevel = null,
    Object? goal = freezed,
    Object? mesocycleWeeks = freezed,
    Object? isGenerated = null,
    Object? recommendedSchedule = freezed,
    Object? isActive = null,
  }) {
    return _then(
      _$TrainingPlanModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        daysPerWeek: null == daysPerWeek
            ? _value.daysPerWeek
            : daysPerWeek // ignore: cast_nullable_to_non_nullable
                  as int,
        experienceLevel: null == experienceLevel
            ? _value.experienceLevel
            : experienceLevel // ignore: cast_nullable_to_non_nullable
                  as String,
        goal: freezed == goal
            ? _value.goal
            : goal // ignore: cast_nullable_to_non_nullable
                  as String?,
        mesocycleWeeks: freezed == mesocycleWeeks
            ? _value.mesocycleWeeks
            : mesocycleWeeks // ignore: cast_nullable_to_non_nullable
                  as int?,
        isGenerated: null == isGenerated
            ? _value.isGenerated
            : isGenerated // ignore: cast_nullable_to_non_nullable
                  as bool,
        recommendedSchedule: freezed == recommendedSchedule
            ? _value._recommendedSchedule
            : recommendedSchedule // ignore: cast_nullable_to_non_nullable
                  as List<String?>?,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TrainingPlanModelImpl implements _TrainingPlanModel {
  const _$TrainingPlanModelImpl({
    required this.id,
    required this.name,
    @JsonKey(name: 'created_at') this.createdAt,
    @JsonKey(name: 'days_per_week') required this.daysPerWeek,
    @JsonKey(name: 'experience_level') this.experienceLevel = 'intermediate',
    this.goal,
    @JsonKey(name: 'mesocycle_weeks') this.mesocycleWeeks,
    @JsonKey(name: 'is_generated') this.isGenerated = false,
    @JsonKey(name: 'recommended_schedule')
    final List<String?>? recommendedSchedule,
    @JsonKey(name: 'is_active') this.isActive = false,
  }) : _recommendedSchedule = recommendedSchedule;

  factory _$TrainingPlanModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TrainingPlanModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'days_per_week')
  final int daysPerWeek;
  @override
  @JsonKey(name: 'experience_level')
  final String experienceLevel;

  /// `hypertrophy` or `strength`; drives the volume targets.
  @override
  final String? goal;
  @override
  @JsonKey(name: 'mesocycle_weeks')
  final int? mesocycleWeeks;
  @override
  @JsonKey(name: 'is_generated')
  final bool isGenerated;
  final List<String?>? _recommendedSchedule;
  @override
  @JsonKey(name: 'recommended_schedule')
  List<String?>? get recommendedSchedule {
    final value = _recommendedSchedule;
    if (value == null) return null;
    if (_recommendedSchedule is EqualUnmodifiableListView)
      return _recommendedSchedule;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'is_active')
  final bool isActive;

  @override
  String toString() {
    return 'TrainingPlanModel(id: $id, name: $name, createdAt: $createdAt, daysPerWeek: $daysPerWeek, experienceLevel: $experienceLevel, goal: $goal, mesocycleWeeks: $mesocycleWeeks, isGenerated: $isGenerated, recommendedSchedule: $recommendedSchedule, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TrainingPlanModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.daysPerWeek, daysPerWeek) ||
                other.daysPerWeek == daysPerWeek) &&
            (identical(other.experienceLevel, experienceLevel) ||
                other.experienceLevel == experienceLevel) &&
            (identical(other.goal, goal) || other.goal == goal) &&
            (identical(other.mesocycleWeeks, mesocycleWeeks) ||
                other.mesocycleWeeks == mesocycleWeeks) &&
            (identical(other.isGenerated, isGenerated) ||
                other.isGenerated == isGenerated) &&
            const DeepCollectionEquality().equals(
              other._recommendedSchedule,
              _recommendedSchedule,
            ) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    createdAt,
    daysPerWeek,
    experienceLevel,
    goal,
    mesocycleWeeks,
    isGenerated,
    const DeepCollectionEquality().hash(_recommendedSchedule),
    isActive,
  );

  /// Create a copy of TrainingPlanModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TrainingPlanModelImplCopyWith<_$TrainingPlanModelImpl> get copyWith =>
      __$$TrainingPlanModelImplCopyWithImpl<_$TrainingPlanModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TrainingPlanModelImplToJson(this);
  }
}

abstract class _TrainingPlanModel implements TrainingPlanModel {
  const factory _TrainingPlanModel({
    required final int id,
    required final String name,
    @JsonKey(name: 'created_at') final DateTime? createdAt,
    @JsonKey(name: 'days_per_week') required final int daysPerWeek,
    @JsonKey(name: 'experience_level') final String experienceLevel,
    final String? goal,
    @JsonKey(name: 'mesocycle_weeks') final int? mesocycleWeeks,
    @JsonKey(name: 'is_generated') final bool isGenerated,
    @JsonKey(name: 'recommended_schedule')
    final List<String?>? recommendedSchedule,
    @JsonKey(name: 'is_active') final bool isActive,
  }) = _$TrainingPlanModelImpl;

  factory _TrainingPlanModel.fromJson(Map<String, dynamic> json) =
      _$TrainingPlanModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'days_per_week')
  int get daysPerWeek;
  @override
  @JsonKey(name: 'experience_level')
  String get experienceLevel;

  /// `hypertrophy` or `strength`; drives the volume targets.
  @override
  String? get goal;
  @override
  @JsonKey(name: 'mesocycle_weeks')
  int? get mesocycleWeeks;
  @override
  @JsonKey(name: 'is_generated')
  bool get isGenerated;
  @override
  @JsonKey(name: 'recommended_schedule')
  List<String?>? get recommendedSchedule;
  @override
  @JsonKey(name: 'is_active')
  bool get isActive;

  /// Create a copy of TrainingPlanModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TrainingPlanModelImplCopyWith<_$TrainingPlanModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TrainingWorkoutModel _$TrainingWorkoutModelFromJson(Map<String, dynamic> json) {
  return _TrainingWorkoutModel.fromJson(json);
}

/// @nodoc
mixin _$TrainingWorkoutModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'day_order')
  int get dayOrder => throw _privateConstructorUsedError;

  /// Serializes this TrainingWorkoutModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TrainingWorkoutModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TrainingWorkoutModelCopyWith<TrainingWorkoutModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TrainingWorkoutModelCopyWith<$Res> {
  factory $TrainingWorkoutModelCopyWith(
    TrainingWorkoutModel value,
    $Res Function(TrainingWorkoutModel) then,
  ) = _$TrainingWorkoutModelCopyWithImpl<$Res, TrainingWorkoutModel>;
  @useResult
  $Res call({int id, String name, @JsonKey(name: 'day_order') int dayOrder});
}

/// @nodoc
class _$TrainingWorkoutModelCopyWithImpl<
  $Res,
  $Val extends TrainingWorkoutModel
>
    implements $TrainingWorkoutModelCopyWith<$Res> {
  _$TrainingWorkoutModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TrainingWorkoutModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null, Object? dayOrder = null}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            dayOrder: null == dayOrder
                ? _value.dayOrder
                : dayOrder // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TrainingWorkoutModelImplCopyWith<$Res>
    implements $TrainingWorkoutModelCopyWith<$Res> {
  factory _$$TrainingWorkoutModelImplCopyWith(
    _$TrainingWorkoutModelImpl value,
    $Res Function(_$TrainingWorkoutModelImpl) then,
  ) = __$$TrainingWorkoutModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, @JsonKey(name: 'day_order') int dayOrder});
}

/// @nodoc
class __$$TrainingWorkoutModelImplCopyWithImpl<$Res>
    extends _$TrainingWorkoutModelCopyWithImpl<$Res, _$TrainingWorkoutModelImpl>
    implements _$$TrainingWorkoutModelImplCopyWith<$Res> {
  __$$TrainingWorkoutModelImplCopyWithImpl(
    _$TrainingWorkoutModelImpl _value,
    $Res Function(_$TrainingWorkoutModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TrainingWorkoutModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null, Object? dayOrder = null}) {
    return _then(
      _$TrainingWorkoutModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        dayOrder: null == dayOrder
            ? _value.dayOrder
            : dayOrder // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TrainingWorkoutModelImpl implements _TrainingWorkoutModel {
  const _$TrainingWorkoutModelImpl({
    required this.id,
    required this.name,
    @JsonKey(name: 'day_order') required this.dayOrder,
  });

  factory _$TrainingWorkoutModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TrainingWorkoutModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  @JsonKey(name: 'day_order')
  final int dayOrder;

  @override
  String toString() {
    return 'TrainingWorkoutModel(id: $id, name: $name, dayOrder: $dayOrder)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TrainingWorkoutModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.dayOrder, dayOrder) ||
                other.dayOrder == dayOrder));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, dayOrder);

  /// Create a copy of TrainingWorkoutModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TrainingWorkoutModelImplCopyWith<_$TrainingWorkoutModelImpl>
  get copyWith =>
      __$$TrainingWorkoutModelImplCopyWithImpl<_$TrainingWorkoutModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TrainingWorkoutModelImplToJson(this);
  }
}

abstract class _TrainingWorkoutModel implements TrainingWorkoutModel {
  const factory _TrainingWorkoutModel({
    required final int id,
    required final String name,
    @JsonKey(name: 'day_order') required final int dayOrder,
  }) = _$TrainingWorkoutModelImpl;

  factory _TrainingWorkoutModel.fromJson(Map<String, dynamic> json) =
      _$TrainingWorkoutModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  @JsonKey(name: 'day_order')
  int get dayOrder;

  /// Create a copy of TrainingWorkoutModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TrainingWorkoutModelImplCopyWith<_$TrainingWorkoutModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ActivePlanProgressModel _$ActivePlanProgressModelFromJson(
  Map<String, dynamic> json,
) {
  return _ActivePlanProgressModel.fromJson(json);
}

/// @nodoc
mixin _$ActivePlanProgressModel {
  @JsonKey(name: 'plan_id')
  int get planId => throw _privateConstructorUsedError;
  @JsonKey(name: 'plan_name')
  String get planName => throw _privateConstructorUsedError;
  @JsonKey(name: 'current_week')
  int get currentWeek => throw _privateConstructorUsedError;
  @JsonKey(name: 'mesocycle_weeks')
  int? get mesocycleWeeks => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_complete')
  bool get isComplete => throw _privateConstructorUsedError;
  @JsonKey(name: 'next_workout_id')
  int? get nextWorkoutId => throw _privateConstructorUsedError;
  @JsonKey(name: 'next_workout_name')
  String? get nextWorkoutName => throw _privateConstructorUsedError;

  /// Serializes this ActivePlanProgressModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ActivePlanProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ActivePlanProgressModelCopyWith<ActivePlanProgressModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ActivePlanProgressModelCopyWith<$Res> {
  factory $ActivePlanProgressModelCopyWith(
    ActivePlanProgressModel value,
    $Res Function(ActivePlanProgressModel) then,
  ) = _$ActivePlanProgressModelCopyWithImpl<$Res, ActivePlanProgressModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'plan_id') int planId,
    @JsonKey(name: 'plan_name') String planName,
    @JsonKey(name: 'current_week') int currentWeek,
    @JsonKey(name: 'mesocycle_weeks') int? mesocycleWeeks,
    @JsonKey(name: 'is_complete') bool isComplete,
    @JsonKey(name: 'next_workout_id') int? nextWorkoutId,
    @JsonKey(name: 'next_workout_name') String? nextWorkoutName,
  });
}

/// @nodoc
class _$ActivePlanProgressModelCopyWithImpl<
  $Res,
  $Val extends ActivePlanProgressModel
>
    implements $ActivePlanProgressModelCopyWith<$Res> {
  _$ActivePlanProgressModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ActivePlanProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? planId = null,
    Object? planName = null,
    Object? currentWeek = null,
    Object? mesocycleWeeks = freezed,
    Object? isComplete = null,
    Object? nextWorkoutId = freezed,
    Object? nextWorkoutName = freezed,
  }) {
    return _then(
      _value.copyWith(
            planId: null == planId
                ? _value.planId
                : planId // ignore: cast_nullable_to_non_nullable
                      as int,
            planName: null == planName
                ? _value.planName
                : planName // ignore: cast_nullable_to_non_nullable
                      as String,
            currentWeek: null == currentWeek
                ? _value.currentWeek
                : currentWeek // ignore: cast_nullable_to_non_nullable
                      as int,
            mesocycleWeeks: freezed == mesocycleWeeks
                ? _value.mesocycleWeeks
                : mesocycleWeeks // ignore: cast_nullable_to_non_nullable
                      as int?,
            isComplete: null == isComplete
                ? _value.isComplete
                : isComplete // ignore: cast_nullable_to_non_nullable
                      as bool,
            nextWorkoutId: freezed == nextWorkoutId
                ? _value.nextWorkoutId
                : nextWorkoutId // ignore: cast_nullable_to_non_nullable
                      as int?,
            nextWorkoutName: freezed == nextWorkoutName
                ? _value.nextWorkoutName
                : nextWorkoutName // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ActivePlanProgressModelImplCopyWith<$Res>
    implements $ActivePlanProgressModelCopyWith<$Res> {
  factory _$$ActivePlanProgressModelImplCopyWith(
    _$ActivePlanProgressModelImpl value,
    $Res Function(_$ActivePlanProgressModelImpl) then,
  ) = __$$ActivePlanProgressModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'plan_id') int planId,
    @JsonKey(name: 'plan_name') String planName,
    @JsonKey(name: 'current_week') int currentWeek,
    @JsonKey(name: 'mesocycle_weeks') int? mesocycleWeeks,
    @JsonKey(name: 'is_complete') bool isComplete,
    @JsonKey(name: 'next_workout_id') int? nextWorkoutId,
    @JsonKey(name: 'next_workout_name') String? nextWorkoutName,
  });
}

/// @nodoc
class __$$ActivePlanProgressModelImplCopyWithImpl<$Res>
    extends
        _$ActivePlanProgressModelCopyWithImpl<
          $Res,
          _$ActivePlanProgressModelImpl
        >
    implements _$$ActivePlanProgressModelImplCopyWith<$Res> {
  __$$ActivePlanProgressModelImplCopyWithImpl(
    _$ActivePlanProgressModelImpl _value,
    $Res Function(_$ActivePlanProgressModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ActivePlanProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? planId = null,
    Object? planName = null,
    Object? currentWeek = null,
    Object? mesocycleWeeks = freezed,
    Object? isComplete = null,
    Object? nextWorkoutId = freezed,
    Object? nextWorkoutName = freezed,
  }) {
    return _then(
      _$ActivePlanProgressModelImpl(
        planId: null == planId
            ? _value.planId
            : planId // ignore: cast_nullable_to_non_nullable
                  as int,
        planName: null == planName
            ? _value.planName
            : planName // ignore: cast_nullable_to_non_nullable
                  as String,
        currentWeek: null == currentWeek
            ? _value.currentWeek
            : currentWeek // ignore: cast_nullable_to_non_nullable
                  as int,
        mesocycleWeeks: freezed == mesocycleWeeks
            ? _value.mesocycleWeeks
            : mesocycleWeeks // ignore: cast_nullable_to_non_nullable
                  as int?,
        isComplete: null == isComplete
            ? _value.isComplete
            : isComplete // ignore: cast_nullable_to_non_nullable
                  as bool,
        nextWorkoutId: freezed == nextWorkoutId
            ? _value.nextWorkoutId
            : nextWorkoutId // ignore: cast_nullable_to_non_nullable
                  as int?,
        nextWorkoutName: freezed == nextWorkoutName
            ? _value.nextWorkoutName
            : nextWorkoutName // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ActivePlanProgressModelImpl implements _ActivePlanProgressModel {
  const _$ActivePlanProgressModelImpl({
    @JsonKey(name: 'plan_id') required this.planId,
    @JsonKey(name: 'plan_name') required this.planName,
    @JsonKey(name: 'current_week') required this.currentWeek,
    @JsonKey(name: 'mesocycle_weeks') this.mesocycleWeeks,
    @JsonKey(name: 'is_complete') required this.isComplete,
    @JsonKey(name: 'next_workout_id') this.nextWorkoutId,
    @JsonKey(name: 'next_workout_name') this.nextWorkoutName,
  });

  factory _$ActivePlanProgressModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ActivePlanProgressModelImplFromJson(json);

  @override
  @JsonKey(name: 'plan_id')
  final int planId;
  @override
  @JsonKey(name: 'plan_name')
  final String planName;
  @override
  @JsonKey(name: 'current_week')
  final int currentWeek;
  @override
  @JsonKey(name: 'mesocycle_weeks')
  final int? mesocycleWeeks;
  @override
  @JsonKey(name: 'is_complete')
  final bool isComplete;
  @override
  @JsonKey(name: 'next_workout_id')
  final int? nextWorkoutId;
  @override
  @JsonKey(name: 'next_workout_name')
  final String? nextWorkoutName;

  @override
  String toString() {
    return 'ActivePlanProgressModel(planId: $planId, planName: $planName, currentWeek: $currentWeek, mesocycleWeeks: $mesocycleWeeks, isComplete: $isComplete, nextWorkoutId: $nextWorkoutId, nextWorkoutName: $nextWorkoutName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ActivePlanProgressModelImpl &&
            (identical(other.planId, planId) || other.planId == planId) &&
            (identical(other.planName, planName) ||
                other.planName == planName) &&
            (identical(other.currentWeek, currentWeek) ||
                other.currentWeek == currentWeek) &&
            (identical(other.mesocycleWeeks, mesocycleWeeks) ||
                other.mesocycleWeeks == mesocycleWeeks) &&
            (identical(other.isComplete, isComplete) ||
                other.isComplete == isComplete) &&
            (identical(other.nextWorkoutId, nextWorkoutId) ||
                other.nextWorkoutId == nextWorkoutId) &&
            (identical(other.nextWorkoutName, nextWorkoutName) ||
                other.nextWorkoutName == nextWorkoutName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    planId,
    planName,
    currentWeek,
    mesocycleWeeks,
    isComplete,
    nextWorkoutId,
    nextWorkoutName,
  );

  /// Create a copy of ActivePlanProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ActivePlanProgressModelImplCopyWith<_$ActivePlanProgressModelImpl>
  get copyWith =>
      __$$ActivePlanProgressModelImplCopyWithImpl<
        _$ActivePlanProgressModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ActivePlanProgressModelImplToJson(this);
  }
}

abstract class _ActivePlanProgressModel implements ActivePlanProgressModel {
  const factory _ActivePlanProgressModel({
    @JsonKey(name: 'plan_id') required final int planId,
    @JsonKey(name: 'plan_name') required final String planName,
    @JsonKey(name: 'current_week') required final int currentWeek,
    @JsonKey(name: 'mesocycle_weeks') final int? mesocycleWeeks,
    @JsonKey(name: 'is_complete') required final bool isComplete,
    @JsonKey(name: 'next_workout_id') final int? nextWorkoutId,
    @JsonKey(name: 'next_workout_name') final String? nextWorkoutName,
  }) = _$ActivePlanProgressModelImpl;

  factory _ActivePlanProgressModel.fromJson(Map<String, dynamic> json) =
      _$ActivePlanProgressModelImpl.fromJson;

  @override
  @JsonKey(name: 'plan_id')
  int get planId;
  @override
  @JsonKey(name: 'plan_name')
  String get planName;
  @override
  @JsonKey(name: 'current_week')
  int get currentWeek;
  @override
  @JsonKey(name: 'mesocycle_weeks')
  int? get mesocycleWeeks;
  @override
  @JsonKey(name: 'is_complete')
  bool get isComplete;
  @override
  @JsonKey(name: 'next_workout_id')
  int? get nextWorkoutId;
  @override
  @JsonKey(name: 'next_workout_name')
  String? get nextWorkoutName;

  /// Create a copy of ActivePlanProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ActivePlanProgressModelImplCopyWith<_$ActivePlanProgressModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

StartedWorkoutSessionModel _$StartedWorkoutSessionModelFromJson(
  Map<String, dynamic> json,
) {
  return _StartedWorkoutSessionModel.fromJson(json);
}

/// @nodoc
mixin _$StartedWorkoutSessionModel {
  @JsonKey(name: 'session_id')
  int get sessionId => throw _privateConstructorUsedError;
  @JsonKey(name: 'week_number')
  int get weekNumber => throw _privateConstructorUsedError;

  /// Serializes this StartedWorkoutSessionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StartedWorkoutSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StartedWorkoutSessionModelCopyWith<StartedWorkoutSessionModel>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StartedWorkoutSessionModelCopyWith<$Res> {
  factory $StartedWorkoutSessionModelCopyWith(
    StartedWorkoutSessionModel value,
    $Res Function(StartedWorkoutSessionModel) then,
  ) =
      _$StartedWorkoutSessionModelCopyWithImpl<
        $Res,
        StartedWorkoutSessionModel
      >;
  @useResult
  $Res call({
    @JsonKey(name: 'session_id') int sessionId,
    @JsonKey(name: 'week_number') int weekNumber,
  });
}

/// @nodoc
class _$StartedWorkoutSessionModelCopyWithImpl<
  $Res,
  $Val extends StartedWorkoutSessionModel
>
    implements $StartedWorkoutSessionModelCopyWith<$Res> {
  _$StartedWorkoutSessionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StartedWorkoutSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? sessionId = null, Object? weekNumber = null}) {
    return _then(
      _value.copyWith(
            sessionId: null == sessionId
                ? _value.sessionId
                : sessionId // ignore: cast_nullable_to_non_nullable
                      as int,
            weekNumber: null == weekNumber
                ? _value.weekNumber
                : weekNumber // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StartedWorkoutSessionModelImplCopyWith<$Res>
    implements $StartedWorkoutSessionModelCopyWith<$Res> {
  factory _$$StartedWorkoutSessionModelImplCopyWith(
    _$StartedWorkoutSessionModelImpl value,
    $Res Function(_$StartedWorkoutSessionModelImpl) then,
  ) = __$$StartedWorkoutSessionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'session_id') int sessionId,
    @JsonKey(name: 'week_number') int weekNumber,
  });
}

/// @nodoc
class __$$StartedWorkoutSessionModelImplCopyWithImpl<$Res>
    extends
        _$StartedWorkoutSessionModelCopyWithImpl<
          $Res,
          _$StartedWorkoutSessionModelImpl
        >
    implements _$$StartedWorkoutSessionModelImplCopyWith<$Res> {
  __$$StartedWorkoutSessionModelImplCopyWithImpl(
    _$StartedWorkoutSessionModelImpl _value,
    $Res Function(_$StartedWorkoutSessionModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StartedWorkoutSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? sessionId = null, Object? weekNumber = null}) {
    return _then(
      _$StartedWorkoutSessionModelImpl(
        sessionId: null == sessionId
            ? _value.sessionId
            : sessionId // ignore: cast_nullable_to_non_nullable
                  as int,
        weekNumber: null == weekNumber
            ? _value.weekNumber
            : weekNumber // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StartedWorkoutSessionModelImpl implements _StartedWorkoutSessionModel {
  const _$StartedWorkoutSessionModelImpl({
    @JsonKey(name: 'session_id') required this.sessionId,
    @JsonKey(name: 'week_number') required this.weekNumber,
  });

  factory _$StartedWorkoutSessionModelImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$StartedWorkoutSessionModelImplFromJson(json);

  @override
  @JsonKey(name: 'session_id')
  final int sessionId;
  @override
  @JsonKey(name: 'week_number')
  final int weekNumber;

  @override
  String toString() {
    return 'StartedWorkoutSessionModel(sessionId: $sessionId, weekNumber: $weekNumber)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StartedWorkoutSessionModelImpl &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            (identical(other.weekNumber, weekNumber) ||
                other.weekNumber == weekNumber));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, sessionId, weekNumber);

  /// Create a copy of StartedWorkoutSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StartedWorkoutSessionModelImplCopyWith<_$StartedWorkoutSessionModelImpl>
  get copyWith =>
      __$$StartedWorkoutSessionModelImplCopyWithImpl<
        _$StartedWorkoutSessionModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StartedWorkoutSessionModelImplToJson(this);
  }
}

abstract class _StartedWorkoutSessionModel
    implements StartedWorkoutSessionModel {
  const factory _StartedWorkoutSessionModel({
    @JsonKey(name: 'session_id') required final int sessionId,
    @JsonKey(name: 'week_number') required final int weekNumber,
  }) = _$StartedWorkoutSessionModelImpl;

  factory _StartedWorkoutSessionModel.fromJson(Map<String, dynamic> json) =
      _$StartedWorkoutSessionModelImpl.fromJson;

  @override
  @JsonKey(name: 'session_id')
  int get sessionId;
  @override
  @JsonKey(name: 'week_number')
  int get weekNumber;

  /// Create a copy of StartedWorkoutSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StartedWorkoutSessionModelImplCopyWith<_$StartedWorkoutSessionModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ExerciseCatalogModel _$ExerciseCatalogModelFromJson(Map<String, dynamic> json) {
  return _ExerciseCatalogModel.fromJson(json);
}

/// @nodoc
mixin _$ExerciseCatalogModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'movement_pattern')
  String get movementPattern => throw _privateConstructorUsedError;
  @JsonKey(name: 'loading_scheme')
  ExerciseLoadingScheme get loadingScheme => throw _privateConstructorUsedError;
  String get equipment => throw _privateConstructorUsedError;

  /// Bodyweight exercise prescribed by RIR only, without a rep range.
  @JsonKey(name: 'rir_only')
  bool get rirOnly => throw _privateConstructorUsedError;

  /// Muscle -> share of a set (1.0 direct, 0.5 indirect).
  @JsonKey(name: 'muscle_weights')
  Map<String, double> get muscleWeights => throw _privateConstructorUsedError;

  /// Serializes this ExerciseCatalogModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExerciseCatalogModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExerciseCatalogModelCopyWith<ExerciseCatalogModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExerciseCatalogModelCopyWith<$Res> {
  factory $ExerciseCatalogModelCopyWith(
    ExerciseCatalogModel value,
    $Res Function(ExerciseCatalogModel) then,
  ) = _$ExerciseCatalogModelCopyWithImpl<$Res, ExerciseCatalogModel>;
  @useResult
  $Res call({
    int id,
    String name,
    @JsonKey(name: 'movement_pattern') String movementPattern,
    @JsonKey(name: 'loading_scheme') ExerciseLoadingScheme loadingScheme,
    String equipment,
    @JsonKey(name: 'rir_only') bool rirOnly,
    @JsonKey(name: 'muscle_weights') Map<String, double> muscleWeights,
  });
}

/// @nodoc
class _$ExerciseCatalogModelCopyWithImpl<
  $Res,
  $Val extends ExerciseCatalogModel
>
    implements $ExerciseCatalogModelCopyWith<$Res> {
  _$ExerciseCatalogModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExerciseCatalogModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? movementPattern = null,
    Object? loadingScheme = null,
    Object? equipment = null,
    Object? rirOnly = null,
    Object? muscleWeights = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            movementPattern: null == movementPattern
                ? _value.movementPattern
                : movementPattern // ignore: cast_nullable_to_non_nullable
                      as String,
            loadingScheme: null == loadingScheme
                ? _value.loadingScheme
                : loadingScheme // ignore: cast_nullable_to_non_nullable
                      as ExerciseLoadingScheme,
            equipment: null == equipment
                ? _value.equipment
                : equipment // ignore: cast_nullable_to_non_nullable
                      as String,
            rirOnly: null == rirOnly
                ? _value.rirOnly
                : rirOnly // ignore: cast_nullable_to_non_nullable
                      as bool,
            muscleWeights: null == muscleWeights
                ? _value.muscleWeights
                : muscleWeights // ignore: cast_nullable_to_non_nullable
                      as Map<String, double>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ExerciseCatalogModelImplCopyWith<$Res>
    implements $ExerciseCatalogModelCopyWith<$Res> {
  factory _$$ExerciseCatalogModelImplCopyWith(
    _$ExerciseCatalogModelImpl value,
    $Res Function(_$ExerciseCatalogModelImpl) then,
  ) = __$$ExerciseCatalogModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String name,
    @JsonKey(name: 'movement_pattern') String movementPattern,
    @JsonKey(name: 'loading_scheme') ExerciseLoadingScheme loadingScheme,
    String equipment,
    @JsonKey(name: 'rir_only') bool rirOnly,
    @JsonKey(name: 'muscle_weights') Map<String, double> muscleWeights,
  });
}

/// @nodoc
class __$$ExerciseCatalogModelImplCopyWithImpl<$Res>
    extends _$ExerciseCatalogModelCopyWithImpl<$Res, _$ExerciseCatalogModelImpl>
    implements _$$ExerciseCatalogModelImplCopyWith<$Res> {
  __$$ExerciseCatalogModelImplCopyWithImpl(
    _$ExerciseCatalogModelImpl _value,
    $Res Function(_$ExerciseCatalogModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExerciseCatalogModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? movementPattern = null,
    Object? loadingScheme = null,
    Object? equipment = null,
    Object? rirOnly = null,
    Object? muscleWeights = null,
  }) {
    return _then(
      _$ExerciseCatalogModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        movementPattern: null == movementPattern
            ? _value.movementPattern
            : movementPattern // ignore: cast_nullable_to_non_nullable
                  as String,
        loadingScheme: null == loadingScheme
            ? _value.loadingScheme
            : loadingScheme // ignore: cast_nullable_to_non_nullable
                  as ExerciseLoadingScheme,
        equipment: null == equipment
            ? _value.equipment
            : equipment // ignore: cast_nullable_to_non_nullable
                  as String,
        rirOnly: null == rirOnly
            ? _value.rirOnly
            : rirOnly // ignore: cast_nullable_to_non_nullable
                  as bool,
        muscleWeights: null == muscleWeights
            ? _value._muscleWeights
            : muscleWeights // ignore: cast_nullable_to_non_nullable
                  as Map<String, double>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ExerciseCatalogModelImpl extends _ExerciseCatalogModel {
  const _$ExerciseCatalogModelImpl({
    required this.id,
    required this.name,
    @JsonKey(name: 'movement_pattern') this.movementPattern = '',
    @JsonKey(name: 'loading_scheme')
    this.loadingScheme = ExerciseLoadingScheme.weight,
    this.equipment = '',
    @JsonKey(name: 'rir_only') this.rirOnly = false,
    @JsonKey(name: 'muscle_weights')
    final Map<String, double> muscleWeights = const {},
  }) : _muscleWeights = muscleWeights,
       super._();

  factory _$ExerciseCatalogModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExerciseCatalogModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  @JsonKey(name: 'movement_pattern')
  final String movementPattern;
  @override
  @JsonKey(name: 'loading_scheme')
  final ExerciseLoadingScheme loadingScheme;
  @override
  @JsonKey()
  final String equipment;

  /// Bodyweight exercise prescribed by RIR only, without a rep range.
  @override
  @JsonKey(name: 'rir_only')
  final bool rirOnly;

  /// Muscle -> share of a set (1.0 direct, 0.5 indirect).
  final Map<String, double> _muscleWeights;

  /// Muscle -> share of a set (1.0 direct, 0.5 indirect).
  @override
  @JsonKey(name: 'muscle_weights')
  Map<String, double> get muscleWeights {
    if (_muscleWeights is EqualUnmodifiableMapView) return _muscleWeights;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_muscleWeights);
  }

  @override
  String toString() {
    return 'ExerciseCatalogModel(id: $id, name: $name, movementPattern: $movementPattern, loadingScheme: $loadingScheme, equipment: $equipment, rirOnly: $rirOnly, muscleWeights: $muscleWeights)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExerciseCatalogModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.movementPattern, movementPattern) ||
                other.movementPattern == movementPattern) &&
            (identical(other.loadingScheme, loadingScheme) ||
                other.loadingScheme == loadingScheme) &&
            (identical(other.equipment, equipment) ||
                other.equipment == equipment) &&
            (identical(other.rirOnly, rirOnly) || other.rirOnly == rirOnly) &&
            const DeepCollectionEquality().equals(
              other._muscleWeights,
              _muscleWeights,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    movementPattern,
    loadingScheme,
    equipment,
    rirOnly,
    const DeepCollectionEquality().hash(_muscleWeights),
  );

  /// Create a copy of ExerciseCatalogModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExerciseCatalogModelImplCopyWith<_$ExerciseCatalogModelImpl>
  get copyWith =>
      __$$ExerciseCatalogModelImplCopyWithImpl<_$ExerciseCatalogModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ExerciseCatalogModelImplToJson(this);
  }
}

abstract class _ExerciseCatalogModel extends ExerciseCatalogModel {
  const factory _ExerciseCatalogModel({
    required final int id,
    required final String name,
    @JsonKey(name: 'movement_pattern') final String movementPattern,
    @JsonKey(name: 'loading_scheme') final ExerciseLoadingScheme loadingScheme,
    final String equipment,
    @JsonKey(name: 'rir_only') final bool rirOnly,
    @JsonKey(name: 'muscle_weights') final Map<String, double> muscleWeights,
  }) = _$ExerciseCatalogModelImpl;
  const _ExerciseCatalogModel._() : super._();

  factory _ExerciseCatalogModel.fromJson(Map<String, dynamic> json) =
      _$ExerciseCatalogModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  @JsonKey(name: 'movement_pattern')
  String get movementPattern;
  @override
  @JsonKey(name: 'loading_scheme')
  ExerciseLoadingScheme get loadingScheme;
  @override
  String get equipment;

  /// Bodyweight exercise prescribed by RIR only, without a rep range.
  @override
  @JsonKey(name: 'rir_only')
  bool get rirOnly;

  /// Muscle -> share of a set (1.0 direct, 0.5 indirect).
  @override
  @JsonKey(name: 'muscle_weights')
  Map<String, double> get muscleWeights;

  /// Create a copy of ExerciseCatalogModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExerciseCatalogModelImplCopyWith<_$ExerciseCatalogModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WorkoutExerciseModel _$WorkoutExerciseModelFromJson(Map<String, dynamic> json) {
  return _WorkoutExerciseModel.fromJson(json);
}

/// @nodoc
mixin _$WorkoutExerciseModel {
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'exercise_id')
  int get exerciseId => throw _privateConstructorUsedError;
  @JsonKey(name: 'loading_scheme')
  ExerciseLoadingScheme get loadingScheme => throw _privateConstructorUsedError;
  int get position => throw _privateConstructorUsedError;
  @JsonKey(name: 'target_sets')
  int get targetSets => throw _privateConstructorUsedError;

  /// Null for RIR-only exercises.
  @JsonKey(name: 'rep_min')
  int? get repMin => throw _privateConstructorUsedError;
  @JsonKey(name: 'rep_max')
  int? get repMax => throw _privateConstructorUsedError;
  @JsonKey(name: 'rir_only')
  bool get rirOnly => throw _privateConstructorUsedError;
  @JsonKey(name: 'target_rir')
  int? get targetRir => throw _privateConstructorUsedError;
  @JsonKey(name: 'rest_seconds')
  int get restSeconds => throw _privateConstructorUsedError;

  /// Serializes this WorkoutExerciseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorkoutExerciseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkoutExerciseModelCopyWith<WorkoutExerciseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkoutExerciseModelCopyWith<$Res> {
  factory $WorkoutExerciseModelCopyWith(
    WorkoutExerciseModel value,
    $Res Function(WorkoutExerciseModel) then,
  ) = _$WorkoutExerciseModelCopyWithImpl<$Res, WorkoutExerciseModel>;
  @useResult
  $Res call({
    int id,
    @JsonKey(name: 'exercise_id') int exerciseId,
    @JsonKey(name: 'loading_scheme') ExerciseLoadingScheme loadingScheme,
    int position,
    @JsonKey(name: 'target_sets') int targetSets,
    @JsonKey(name: 'rep_min') int? repMin,
    @JsonKey(name: 'rep_max') int? repMax,
    @JsonKey(name: 'rir_only') bool rirOnly,
    @JsonKey(name: 'target_rir') int? targetRir,
    @JsonKey(name: 'rest_seconds') int restSeconds,
  });
}

/// @nodoc
class _$WorkoutExerciseModelCopyWithImpl<
  $Res,
  $Val extends WorkoutExerciseModel
>
    implements $WorkoutExerciseModelCopyWith<$Res> {
  _$WorkoutExerciseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkoutExerciseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? exerciseId = null,
    Object? loadingScheme = null,
    Object? position = null,
    Object? targetSets = null,
    Object? repMin = freezed,
    Object? repMax = freezed,
    Object? rirOnly = null,
    Object? targetRir = freezed,
    Object? restSeconds = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            exerciseId: null == exerciseId
                ? _value.exerciseId
                : exerciseId // ignore: cast_nullable_to_non_nullable
                      as int,
            loadingScheme: null == loadingScheme
                ? _value.loadingScheme
                : loadingScheme // ignore: cast_nullable_to_non_nullable
                      as ExerciseLoadingScheme,
            position: null == position
                ? _value.position
                : position // ignore: cast_nullable_to_non_nullable
                      as int,
            targetSets: null == targetSets
                ? _value.targetSets
                : targetSets // ignore: cast_nullable_to_non_nullable
                      as int,
            repMin: freezed == repMin
                ? _value.repMin
                : repMin // ignore: cast_nullable_to_non_nullable
                      as int?,
            repMax: freezed == repMax
                ? _value.repMax
                : repMax // ignore: cast_nullable_to_non_nullable
                      as int?,
            rirOnly: null == rirOnly
                ? _value.rirOnly
                : rirOnly // ignore: cast_nullable_to_non_nullable
                      as bool,
            targetRir: freezed == targetRir
                ? _value.targetRir
                : targetRir // ignore: cast_nullable_to_non_nullable
                      as int?,
            restSeconds: null == restSeconds
                ? _value.restSeconds
                : restSeconds // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WorkoutExerciseModelImplCopyWith<$Res>
    implements $WorkoutExerciseModelCopyWith<$Res> {
  factory _$$WorkoutExerciseModelImplCopyWith(
    _$WorkoutExerciseModelImpl value,
    $Res Function(_$WorkoutExerciseModelImpl) then,
  ) = __$$WorkoutExerciseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    @JsonKey(name: 'exercise_id') int exerciseId,
    @JsonKey(name: 'loading_scheme') ExerciseLoadingScheme loadingScheme,
    int position,
    @JsonKey(name: 'target_sets') int targetSets,
    @JsonKey(name: 'rep_min') int? repMin,
    @JsonKey(name: 'rep_max') int? repMax,
    @JsonKey(name: 'rir_only') bool rirOnly,
    @JsonKey(name: 'target_rir') int? targetRir,
    @JsonKey(name: 'rest_seconds') int restSeconds,
  });
}

/// @nodoc
class __$$WorkoutExerciseModelImplCopyWithImpl<$Res>
    extends _$WorkoutExerciseModelCopyWithImpl<$Res, _$WorkoutExerciseModelImpl>
    implements _$$WorkoutExerciseModelImplCopyWith<$Res> {
  __$$WorkoutExerciseModelImplCopyWithImpl(
    _$WorkoutExerciseModelImpl _value,
    $Res Function(_$WorkoutExerciseModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorkoutExerciseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? exerciseId = null,
    Object? loadingScheme = null,
    Object? position = null,
    Object? targetSets = null,
    Object? repMin = freezed,
    Object? repMax = freezed,
    Object? rirOnly = null,
    Object? targetRir = freezed,
    Object? restSeconds = null,
  }) {
    return _then(
      _$WorkoutExerciseModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        exerciseId: null == exerciseId
            ? _value.exerciseId
            : exerciseId // ignore: cast_nullable_to_non_nullable
                  as int,
        loadingScheme: null == loadingScheme
            ? _value.loadingScheme
            : loadingScheme // ignore: cast_nullable_to_non_nullable
                  as ExerciseLoadingScheme,
        position: null == position
            ? _value.position
            : position // ignore: cast_nullable_to_non_nullable
                  as int,
        targetSets: null == targetSets
            ? _value.targetSets
            : targetSets // ignore: cast_nullable_to_non_nullable
                  as int,
        repMin: freezed == repMin
            ? _value.repMin
            : repMin // ignore: cast_nullable_to_non_nullable
                  as int?,
        repMax: freezed == repMax
            ? _value.repMax
            : repMax // ignore: cast_nullable_to_non_nullable
                  as int?,
        rirOnly: null == rirOnly
            ? _value.rirOnly
            : rirOnly // ignore: cast_nullable_to_non_nullable
                  as bool,
        targetRir: freezed == targetRir
            ? _value.targetRir
            : targetRir // ignore: cast_nullable_to_non_nullable
                  as int?,
        restSeconds: null == restSeconds
            ? _value.restSeconds
            : restSeconds // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkoutExerciseModelImpl implements _WorkoutExerciseModel {
  const _$WorkoutExerciseModelImpl({
    required this.id,
    @JsonKey(name: 'exercise_id') required this.exerciseId,
    @JsonKey(name: 'loading_scheme') required this.loadingScheme,
    required this.position,
    @JsonKey(name: 'target_sets') required this.targetSets,
    @JsonKey(name: 'rep_min') this.repMin,
    @JsonKey(name: 'rep_max') this.repMax,
    @JsonKey(name: 'rir_only') this.rirOnly = false,
    @JsonKey(name: 'target_rir') this.targetRir,
    @JsonKey(name: 'rest_seconds') required this.restSeconds,
  });

  factory _$WorkoutExerciseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkoutExerciseModelImplFromJson(json);

  @override
  final int id;
  @override
  @JsonKey(name: 'exercise_id')
  final int exerciseId;
  @override
  @JsonKey(name: 'loading_scheme')
  final ExerciseLoadingScheme loadingScheme;
  @override
  final int position;
  @override
  @JsonKey(name: 'target_sets')
  final int targetSets;

  /// Null for RIR-only exercises.
  @override
  @JsonKey(name: 'rep_min')
  final int? repMin;
  @override
  @JsonKey(name: 'rep_max')
  final int? repMax;
  @override
  @JsonKey(name: 'rir_only')
  final bool rirOnly;
  @override
  @JsonKey(name: 'target_rir')
  final int? targetRir;
  @override
  @JsonKey(name: 'rest_seconds')
  final int restSeconds;

  @override
  String toString() {
    return 'WorkoutExerciseModel(id: $id, exerciseId: $exerciseId, loadingScheme: $loadingScheme, position: $position, targetSets: $targetSets, repMin: $repMin, repMax: $repMax, rirOnly: $rirOnly, targetRir: $targetRir, restSeconds: $restSeconds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkoutExerciseModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.exerciseId, exerciseId) ||
                other.exerciseId == exerciseId) &&
            (identical(other.loadingScheme, loadingScheme) ||
                other.loadingScheme == loadingScheme) &&
            (identical(other.position, position) ||
                other.position == position) &&
            (identical(other.targetSets, targetSets) ||
                other.targetSets == targetSets) &&
            (identical(other.repMin, repMin) || other.repMin == repMin) &&
            (identical(other.repMax, repMax) || other.repMax == repMax) &&
            (identical(other.rirOnly, rirOnly) || other.rirOnly == rirOnly) &&
            (identical(other.targetRir, targetRir) ||
                other.targetRir == targetRir) &&
            (identical(other.restSeconds, restSeconds) ||
                other.restSeconds == restSeconds));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    exerciseId,
    loadingScheme,
    position,
    targetSets,
    repMin,
    repMax,
    rirOnly,
    targetRir,
    restSeconds,
  );

  /// Create a copy of WorkoutExerciseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkoutExerciseModelImplCopyWith<_$WorkoutExerciseModelImpl>
  get copyWith =>
      __$$WorkoutExerciseModelImplCopyWithImpl<_$WorkoutExerciseModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkoutExerciseModelImplToJson(this);
  }
}

abstract class _WorkoutExerciseModel implements WorkoutExerciseModel {
  const factory _WorkoutExerciseModel({
    required final int id,
    @JsonKey(name: 'exercise_id') required final int exerciseId,
    @JsonKey(name: 'loading_scheme')
    required final ExerciseLoadingScheme loadingScheme,
    required final int position,
    @JsonKey(name: 'target_sets') required final int targetSets,
    @JsonKey(name: 'rep_min') final int? repMin,
    @JsonKey(name: 'rep_max') final int? repMax,
    @JsonKey(name: 'rir_only') final bool rirOnly,
    @JsonKey(name: 'target_rir') final int? targetRir,
    @JsonKey(name: 'rest_seconds') required final int restSeconds,
  }) = _$WorkoutExerciseModelImpl;

  factory _WorkoutExerciseModel.fromJson(Map<String, dynamic> json) =
      _$WorkoutExerciseModelImpl.fromJson;

  @override
  int get id;
  @override
  @JsonKey(name: 'exercise_id')
  int get exerciseId;
  @override
  @JsonKey(name: 'loading_scheme')
  ExerciseLoadingScheme get loadingScheme;
  @override
  int get position;
  @override
  @JsonKey(name: 'target_sets')
  int get targetSets;

  /// Null for RIR-only exercises.
  @override
  @JsonKey(name: 'rep_min')
  int? get repMin;
  @override
  @JsonKey(name: 'rep_max')
  int? get repMax;
  @override
  @JsonKey(name: 'rir_only')
  bool get rirOnly;
  @override
  @JsonKey(name: 'target_rir')
  int? get targetRir;
  @override
  @JsonKey(name: 'rest_seconds')
  int get restSeconds;

  /// Create a copy of WorkoutExerciseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkoutExerciseModelImplCopyWith<_$WorkoutExerciseModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$WorkoutExerciseDraft {
  int? get id => throw _privateConstructorUsedError;
  int get exerciseId => throw _privateConstructorUsedError;
  int get targetSets => throw _privateConstructorUsedError;

  /// Null for RIR-only exercises.
  int? get repMin => throw _privateConstructorUsedError;
  int? get repMax => throw _privateConstructorUsedError;
  int? get targetRir => throw _privateConstructorUsedError;
  int get restSeconds => throw _privateConstructorUsedError;

  /// Create a copy of WorkoutExerciseDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkoutExerciseDraftCopyWith<WorkoutExerciseDraft> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkoutExerciseDraftCopyWith<$Res> {
  factory $WorkoutExerciseDraftCopyWith(
    WorkoutExerciseDraft value,
    $Res Function(WorkoutExerciseDraft) then,
  ) = _$WorkoutExerciseDraftCopyWithImpl<$Res, WorkoutExerciseDraft>;
  @useResult
  $Res call({
    int? id,
    int exerciseId,
    int targetSets,
    int? repMin,
    int? repMax,
    int? targetRir,
    int restSeconds,
  });
}

/// @nodoc
class _$WorkoutExerciseDraftCopyWithImpl<
  $Res,
  $Val extends WorkoutExerciseDraft
>
    implements $WorkoutExerciseDraftCopyWith<$Res> {
  _$WorkoutExerciseDraftCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkoutExerciseDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? exerciseId = null,
    Object? targetSets = null,
    Object? repMin = freezed,
    Object? repMax = freezed,
    Object? targetRir = freezed,
    Object? restSeconds = null,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int?,
            exerciseId: null == exerciseId
                ? _value.exerciseId
                : exerciseId // ignore: cast_nullable_to_non_nullable
                      as int,
            targetSets: null == targetSets
                ? _value.targetSets
                : targetSets // ignore: cast_nullable_to_non_nullable
                      as int,
            repMin: freezed == repMin
                ? _value.repMin
                : repMin // ignore: cast_nullable_to_non_nullable
                      as int?,
            repMax: freezed == repMax
                ? _value.repMax
                : repMax // ignore: cast_nullable_to_non_nullable
                      as int?,
            targetRir: freezed == targetRir
                ? _value.targetRir
                : targetRir // ignore: cast_nullable_to_non_nullable
                      as int?,
            restSeconds: null == restSeconds
                ? _value.restSeconds
                : restSeconds // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WorkoutExerciseDraftImplCopyWith<$Res>
    implements $WorkoutExerciseDraftCopyWith<$Res> {
  factory _$$WorkoutExerciseDraftImplCopyWith(
    _$WorkoutExerciseDraftImpl value,
    $Res Function(_$WorkoutExerciseDraftImpl) then,
  ) = __$$WorkoutExerciseDraftImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int? id,
    int exerciseId,
    int targetSets,
    int? repMin,
    int? repMax,
    int? targetRir,
    int restSeconds,
  });
}

/// @nodoc
class __$$WorkoutExerciseDraftImplCopyWithImpl<$Res>
    extends _$WorkoutExerciseDraftCopyWithImpl<$Res, _$WorkoutExerciseDraftImpl>
    implements _$$WorkoutExerciseDraftImplCopyWith<$Res> {
  __$$WorkoutExerciseDraftImplCopyWithImpl(
    _$WorkoutExerciseDraftImpl _value,
    $Res Function(_$WorkoutExerciseDraftImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorkoutExerciseDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? exerciseId = null,
    Object? targetSets = null,
    Object? repMin = freezed,
    Object? repMax = freezed,
    Object? targetRir = freezed,
    Object? restSeconds = null,
  }) {
    return _then(
      _$WorkoutExerciseDraftImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int?,
        exerciseId: null == exerciseId
            ? _value.exerciseId
            : exerciseId // ignore: cast_nullable_to_non_nullable
                  as int,
        targetSets: null == targetSets
            ? _value.targetSets
            : targetSets // ignore: cast_nullable_to_non_nullable
                  as int,
        repMin: freezed == repMin
            ? _value.repMin
            : repMin // ignore: cast_nullable_to_non_nullable
                  as int?,
        repMax: freezed == repMax
            ? _value.repMax
            : repMax // ignore: cast_nullable_to_non_nullable
                  as int?,
        targetRir: freezed == targetRir
            ? _value.targetRir
            : targetRir // ignore: cast_nullable_to_non_nullable
                  as int?,
        restSeconds: null == restSeconds
            ? _value.restSeconds
            : restSeconds // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class _$WorkoutExerciseDraftImpl implements _WorkoutExerciseDraft {
  const _$WorkoutExerciseDraftImpl({
    this.id,
    required this.exerciseId,
    required this.targetSets,
    this.repMin,
    this.repMax,
    this.targetRir,
    required this.restSeconds,
  });

  @override
  final int? id;
  @override
  final int exerciseId;
  @override
  final int targetSets;

  /// Null for RIR-only exercises.
  @override
  final int? repMin;
  @override
  final int? repMax;
  @override
  final int? targetRir;
  @override
  final int restSeconds;

  @override
  String toString() {
    return 'WorkoutExerciseDraft(id: $id, exerciseId: $exerciseId, targetSets: $targetSets, repMin: $repMin, repMax: $repMax, targetRir: $targetRir, restSeconds: $restSeconds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkoutExerciseDraftImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.exerciseId, exerciseId) ||
                other.exerciseId == exerciseId) &&
            (identical(other.targetSets, targetSets) ||
                other.targetSets == targetSets) &&
            (identical(other.repMin, repMin) || other.repMin == repMin) &&
            (identical(other.repMax, repMax) || other.repMax == repMax) &&
            (identical(other.targetRir, targetRir) ||
                other.targetRir == targetRir) &&
            (identical(other.restSeconds, restSeconds) ||
                other.restSeconds == restSeconds));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    exerciseId,
    targetSets,
    repMin,
    repMax,
    targetRir,
    restSeconds,
  );

  /// Create a copy of WorkoutExerciseDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkoutExerciseDraftImplCopyWith<_$WorkoutExerciseDraftImpl>
  get copyWith =>
      __$$WorkoutExerciseDraftImplCopyWithImpl<_$WorkoutExerciseDraftImpl>(
        this,
        _$identity,
      );
}

abstract class _WorkoutExerciseDraft implements WorkoutExerciseDraft {
  const factory _WorkoutExerciseDraft({
    final int? id,
    required final int exerciseId,
    required final int targetSets,
    final int? repMin,
    final int? repMax,
    final int? targetRir,
    required final int restSeconds,
  }) = _$WorkoutExerciseDraftImpl;

  @override
  int? get id;
  @override
  int get exerciseId;
  @override
  int get targetSets;

  /// Null for RIR-only exercises.
  @override
  int? get repMin;
  @override
  int? get repMax;
  @override
  int? get targetRir;
  @override
  int get restSeconds;

  /// Create a copy of WorkoutExerciseDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkoutExerciseDraftImplCopyWith<_$WorkoutExerciseDraftImpl>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$WorkoutDraft {
  int? get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  List<WorkoutExerciseDraft> get exercises =>
      throw _privateConstructorUsedError;

  /// Create a copy of WorkoutDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkoutDraftCopyWith<WorkoutDraft> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkoutDraftCopyWith<$Res> {
  factory $WorkoutDraftCopyWith(
    WorkoutDraft value,
    $Res Function(WorkoutDraft) then,
  ) = _$WorkoutDraftCopyWithImpl<$Res, WorkoutDraft>;
  @useResult
  $Res call({int? id, String name, List<WorkoutExerciseDraft> exercises});
}

/// @nodoc
class _$WorkoutDraftCopyWithImpl<$Res, $Val extends WorkoutDraft>
    implements $WorkoutDraftCopyWith<$Res> {
  _$WorkoutDraftCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkoutDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = null,
    Object? exercises = null,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int?,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            exercises: null == exercises
                ? _value.exercises
                : exercises // ignore: cast_nullable_to_non_nullable
                      as List<WorkoutExerciseDraft>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WorkoutDraftImplCopyWith<$Res>
    implements $WorkoutDraftCopyWith<$Res> {
  factory _$$WorkoutDraftImplCopyWith(
    _$WorkoutDraftImpl value,
    $Res Function(_$WorkoutDraftImpl) then,
  ) = __$$WorkoutDraftImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int? id, String name, List<WorkoutExerciseDraft> exercises});
}

/// @nodoc
class __$$WorkoutDraftImplCopyWithImpl<$Res>
    extends _$WorkoutDraftCopyWithImpl<$Res, _$WorkoutDraftImpl>
    implements _$$WorkoutDraftImplCopyWith<$Res> {
  __$$WorkoutDraftImplCopyWithImpl(
    _$WorkoutDraftImpl _value,
    $Res Function(_$WorkoutDraftImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorkoutDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = null,
    Object? exercises = null,
  }) {
    return _then(
      _$WorkoutDraftImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int?,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        exercises: null == exercises
            ? _value._exercises
            : exercises // ignore: cast_nullable_to_non_nullable
                  as List<WorkoutExerciseDraft>,
      ),
    );
  }
}

/// @nodoc

class _$WorkoutDraftImpl implements _WorkoutDraft {
  const _$WorkoutDraftImpl({
    this.id,
    required this.name,
    final List<WorkoutExerciseDraft> exercises = const [],
  }) : _exercises = exercises;

  @override
  final int? id;
  @override
  final String name;
  final List<WorkoutExerciseDraft> _exercises;
  @override
  @JsonKey()
  List<WorkoutExerciseDraft> get exercises {
    if (_exercises is EqualUnmodifiableListView) return _exercises;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_exercises);
  }

  @override
  String toString() {
    return 'WorkoutDraft(id: $id, name: $name, exercises: $exercises)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkoutDraftImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(
              other._exercises,
              _exercises,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    const DeepCollectionEquality().hash(_exercises),
  );

  /// Create a copy of WorkoutDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkoutDraftImplCopyWith<_$WorkoutDraftImpl> get copyWith =>
      __$$WorkoutDraftImplCopyWithImpl<_$WorkoutDraftImpl>(this, _$identity);
}

abstract class _WorkoutDraft implements WorkoutDraft {
  const factory _WorkoutDraft({
    final int? id,
    required final String name,
    final List<WorkoutExerciseDraft> exercises,
  }) = _$WorkoutDraftImpl;

  @override
  int? get id;
  @override
  String get name;
  @override
  List<WorkoutExerciseDraft> get exercises;

  /// Create a copy of WorkoutDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkoutDraftImplCopyWith<_$WorkoutDraftImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$TrainingPlanDraft {
  String get name => throw _privateConstructorUsedError;
  List<WorkoutDraft> get workouts => throw _privateConstructorUsedError;
  String? get experienceLevel => throw _privateConstructorUsedError;
  String? get goal => throw _privateConstructorUsedError;
  bool get isGenerated => throw _privateConstructorUsedError;

  /// 7 entries (Mon–Sun): workout name or null for a rest day.
  List<String?>? get recommendedSchedule => throw _privateConstructorUsedError;

  /// Create a copy of TrainingPlanDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TrainingPlanDraftCopyWith<TrainingPlanDraft> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TrainingPlanDraftCopyWith<$Res> {
  factory $TrainingPlanDraftCopyWith(
    TrainingPlanDraft value,
    $Res Function(TrainingPlanDraft) then,
  ) = _$TrainingPlanDraftCopyWithImpl<$Res, TrainingPlanDraft>;
  @useResult
  $Res call({
    String name,
    List<WorkoutDraft> workouts,
    String? experienceLevel,
    String? goal,
    bool isGenerated,
    List<String?>? recommendedSchedule,
  });
}

/// @nodoc
class _$TrainingPlanDraftCopyWithImpl<$Res, $Val extends TrainingPlanDraft>
    implements $TrainingPlanDraftCopyWith<$Res> {
  _$TrainingPlanDraftCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TrainingPlanDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? workouts = null,
    Object? experienceLevel = freezed,
    Object? goal = freezed,
    Object? isGenerated = null,
    Object? recommendedSchedule = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            workouts: null == workouts
                ? _value.workouts
                : workouts // ignore: cast_nullable_to_non_nullable
                      as List<WorkoutDraft>,
            experienceLevel: freezed == experienceLevel
                ? _value.experienceLevel
                : experienceLevel // ignore: cast_nullable_to_non_nullable
                      as String?,
            goal: freezed == goal
                ? _value.goal
                : goal // ignore: cast_nullable_to_non_nullable
                      as String?,
            isGenerated: null == isGenerated
                ? _value.isGenerated
                : isGenerated // ignore: cast_nullable_to_non_nullable
                      as bool,
            recommendedSchedule: freezed == recommendedSchedule
                ? _value.recommendedSchedule
                : recommendedSchedule // ignore: cast_nullable_to_non_nullable
                      as List<String?>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TrainingPlanDraftImplCopyWith<$Res>
    implements $TrainingPlanDraftCopyWith<$Res> {
  factory _$$TrainingPlanDraftImplCopyWith(
    _$TrainingPlanDraftImpl value,
    $Res Function(_$TrainingPlanDraftImpl) then,
  ) = __$$TrainingPlanDraftImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    List<WorkoutDraft> workouts,
    String? experienceLevel,
    String? goal,
    bool isGenerated,
    List<String?>? recommendedSchedule,
  });
}

/// @nodoc
class __$$TrainingPlanDraftImplCopyWithImpl<$Res>
    extends _$TrainingPlanDraftCopyWithImpl<$Res, _$TrainingPlanDraftImpl>
    implements _$$TrainingPlanDraftImplCopyWith<$Res> {
  __$$TrainingPlanDraftImplCopyWithImpl(
    _$TrainingPlanDraftImpl _value,
    $Res Function(_$TrainingPlanDraftImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TrainingPlanDraft
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? workouts = null,
    Object? experienceLevel = freezed,
    Object? goal = freezed,
    Object? isGenerated = null,
    Object? recommendedSchedule = freezed,
  }) {
    return _then(
      _$TrainingPlanDraftImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        workouts: null == workouts
            ? _value._workouts
            : workouts // ignore: cast_nullable_to_non_nullable
                  as List<WorkoutDraft>,
        experienceLevel: freezed == experienceLevel
            ? _value.experienceLevel
            : experienceLevel // ignore: cast_nullable_to_non_nullable
                  as String?,
        goal: freezed == goal
            ? _value.goal
            : goal // ignore: cast_nullable_to_non_nullable
                  as String?,
        isGenerated: null == isGenerated
            ? _value.isGenerated
            : isGenerated // ignore: cast_nullable_to_non_nullable
                  as bool,
        recommendedSchedule: freezed == recommendedSchedule
            ? _value._recommendedSchedule
            : recommendedSchedule // ignore: cast_nullable_to_non_nullable
                  as List<String?>?,
      ),
    );
  }
}

/// @nodoc

class _$TrainingPlanDraftImpl implements _TrainingPlanDraft {
  const _$TrainingPlanDraftImpl({
    required this.name,
    required final List<WorkoutDraft> workouts,
    this.experienceLevel,
    this.goal,
    this.isGenerated = false,
    final List<String?>? recommendedSchedule,
  }) : _workouts = workouts,
       _recommendedSchedule = recommendedSchedule;

  @override
  final String name;
  final List<WorkoutDraft> _workouts;
  @override
  List<WorkoutDraft> get workouts {
    if (_workouts is EqualUnmodifiableListView) return _workouts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_workouts);
  }

  @override
  final String? experienceLevel;
  @override
  final String? goal;
  @override
  @JsonKey()
  final bool isGenerated;

  /// 7 entries (Mon–Sun): workout name or null for a rest day.
  final List<String?>? _recommendedSchedule;

  /// 7 entries (Mon–Sun): workout name or null for a rest day.
  @override
  List<String?>? get recommendedSchedule {
    final value = _recommendedSchedule;
    if (value == null) return null;
    if (_recommendedSchedule is EqualUnmodifiableListView)
      return _recommendedSchedule;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'TrainingPlanDraft(name: $name, workouts: $workouts, experienceLevel: $experienceLevel, goal: $goal, isGenerated: $isGenerated, recommendedSchedule: $recommendedSchedule)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TrainingPlanDraftImpl &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(other._workouts, _workouts) &&
            (identical(other.experienceLevel, experienceLevel) ||
                other.experienceLevel == experienceLevel) &&
            (identical(other.goal, goal) || other.goal == goal) &&
            (identical(other.isGenerated, isGenerated) ||
                other.isGenerated == isGenerated) &&
            const DeepCollectionEquality().equals(
              other._recommendedSchedule,
              _recommendedSchedule,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    const DeepCollectionEquality().hash(_workouts),
    experienceLevel,
    goal,
    isGenerated,
    const DeepCollectionEquality().hash(_recommendedSchedule),
  );

  /// Create a copy of TrainingPlanDraft
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TrainingPlanDraftImplCopyWith<_$TrainingPlanDraftImpl> get copyWith =>
      __$$TrainingPlanDraftImplCopyWithImpl<_$TrainingPlanDraftImpl>(
        this,
        _$identity,
      );
}

abstract class _TrainingPlanDraft implements TrainingPlanDraft {
  const factory _TrainingPlanDraft({
    required final String name,
    required final List<WorkoutDraft> workouts,
    final String? experienceLevel,
    final String? goal,
    final bool isGenerated,
    final List<String?>? recommendedSchedule,
  }) = _$TrainingPlanDraftImpl;

  @override
  String get name;
  @override
  List<WorkoutDraft> get workouts;
  @override
  String? get experienceLevel;
  @override
  String? get goal;
  @override
  bool get isGenerated;

  /// 7 entries (Mon–Sun): workout name or null for a rest day.
  @override
  List<String?>? get recommendedSchedule;

  /// Create a copy of TrainingPlanDraft
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TrainingPlanDraftImplCopyWith<_$TrainingPlanDraftImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
