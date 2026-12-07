// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'generated_plan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ScoredExercise _$ScoredExerciseFromJson(Map<String, dynamic> json) {
  return _ScoredExercise.fromJson(json);
}

/// @nodoc
mixin _$ScoredExercise {
  ExerciseCatalogModel get exercise => throw _privateConstructorUsedError;
  double get score => throw _privateConstructorUsedError;

  /// Serializes this ScoredExercise to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ScoredExercise
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ScoredExerciseCopyWith<ScoredExercise> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ScoredExerciseCopyWith<$Res> {
  factory $ScoredExerciseCopyWith(
    ScoredExercise value,
    $Res Function(ScoredExercise) then,
  ) = _$ScoredExerciseCopyWithImpl<$Res, ScoredExercise>;
  @useResult
  $Res call({ExerciseCatalogModel exercise, double score});

  $ExerciseCatalogModelCopyWith<$Res> get exercise;
}

/// @nodoc
class _$ScoredExerciseCopyWithImpl<$Res, $Val extends ScoredExercise>
    implements $ScoredExerciseCopyWith<$Res> {
  _$ScoredExerciseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ScoredExercise
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? exercise = null, Object? score = null}) {
    return _then(
      _value.copyWith(
            exercise: null == exercise
                ? _value.exercise
                : exercise // ignore: cast_nullable_to_non_nullable
                      as ExerciseCatalogModel,
            score: null == score
                ? _value.score
                : score // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }

  /// Create a copy of ScoredExercise
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ExerciseCatalogModelCopyWith<$Res> get exercise {
    return $ExerciseCatalogModelCopyWith<$Res>(_value.exercise, (value) {
      return _then(_value.copyWith(exercise: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ScoredExerciseImplCopyWith<$Res>
    implements $ScoredExerciseCopyWith<$Res> {
  factory _$$ScoredExerciseImplCopyWith(
    _$ScoredExerciseImpl value,
    $Res Function(_$ScoredExerciseImpl) then,
  ) = __$$ScoredExerciseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ExerciseCatalogModel exercise, double score});

  @override
  $ExerciseCatalogModelCopyWith<$Res> get exercise;
}

/// @nodoc
class __$$ScoredExerciseImplCopyWithImpl<$Res>
    extends _$ScoredExerciseCopyWithImpl<$Res, _$ScoredExerciseImpl>
    implements _$$ScoredExerciseImplCopyWith<$Res> {
  __$$ScoredExerciseImplCopyWithImpl(
    _$ScoredExerciseImpl _value,
    $Res Function(_$ScoredExerciseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ScoredExercise
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? exercise = null, Object? score = null}) {
    return _then(
      _$ScoredExerciseImpl(
        exercise: null == exercise
            ? _value.exercise
            : exercise // ignore: cast_nullable_to_non_nullable
                  as ExerciseCatalogModel,
        score: null == score
            ? _value.score
            : score // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ScoredExerciseImpl implements _ScoredExercise {
  const _$ScoredExerciseImpl({required this.exercise, required this.score});

  factory _$ScoredExerciseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ScoredExerciseImplFromJson(json);

  @override
  final ExerciseCatalogModel exercise;
  @override
  final double score;

  @override
  String toString() {
    return 'ScoredExercise(exercise: $exercise, score: $score)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ScoredExerciseImpl &&
            (identical(other.exercise, exercise) ||
                other.exercise == exercise) &&
            (identical(other.score, score) || other.score == score));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, exercise, score);

  /// Create a copy of ScoredExercise
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ScoredExerciseImplCopyWith<_$ScoredExerciseImpl> get copyWith =>
      __$$ScoredExerciseImplCopyWithImpl<_$ScoredExerciseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ScoredExerciseImplToJson(this);
  }
}

abstract class _ScoredExercise implements ScoredExercise {
  const factory _ScoredExercise({
    required final ExerciseCatalogModel exercise,
    required final double score,
  }) = _$ScoredExerciseImpl;

  factory _ScoredExercise.fromJson(Map<String, dynamic> json) =
      _$ScoredExerciseImpl.fromJson;

  @override
  ExerciseCatalogModel get exercise;
  @override
  double get score;

  /// Create a copy of ScoredExercise
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ScoredExerciseImplCopyWith<_$ScoredExerciseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ExercisePrescription _$ExercisePrescriptionFromJson(Map<String, dynamic> json) {
  return _ExercisePrescription.fromJson(json);
}

/// @nodoc
mixin _$ExercisePrescription {
  int get sets => throw _privateConstructorUsedError;
  @JsonKey(name: 'reps_min')
  int get repsMin => throw _privateConstructorUsedError;
  @JsonKey(name: 'reps_max')
  int get repsMax => throw _privateConstructorUsedError;
  int? get rir => throw _privateConstructorUsedError;
  @JsonKey(name: 'rest_sec')
  int get restSeconds => throw _privateConstructorUsedError;

  /// Serializes this ExercisePrescription to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExercisePrescription
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExercisePrescriptionCopyWith<ExercisePrescription> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExercisePrescriptionCopyWith<$Res> {
  factory $ExercisePrescriptionCopyWith(
    ExercisePrescription value,
    $Res Function(ExercisePrescription) then,
  ) = _$ExercisePrescriptionCopyWithImpl<$Res, ExercisePrescription>;
  @useResult
  $Res call({
    int sets,
    @JsonKey(name: 'reps_min') int repsMin,
    @JsonKey(name: 'reps_max') int repsMax,
    int? rir,
    @JsonKey(name: 'rest_sec') int restSeconds,
  });
}

/// @nodoc
class _$ExercisePrescriptionCopyWithImpl<
  $Res,
  $Val extends ExercisePrescription
>
    implements $ExercisePrescriptionCopyWith<$Res> {
  _$ExercisePrescriptionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExercisePrescription
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sets = null,
    Object? repsMin = null,
    Object? repsMax = null,
    Object? rir = freezed,
    Object? restSeconds = null,
  }) {
    return _then(
      _value.copyWith(
            sets: null == sets
                ? _value.sets
                : sets // ignore: cast_nullable_to_non_nullable
                      as int,
            repsMin: null == repsMin
                ? _value.repsMin
                : repsMin // ignore: cast_nullable_to_non_nullable
                      as int,
            repsMax: null == repsMax
                ? _value.repsMax
                : repsMax // ignore: cast_nullable_to_non_nullable
                      as int,
            rir: freezed == rir
                ? _value.rir
                : rir // ignore: cast_nullable_to_non_nullable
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
abstract class _$$ExercisePrescriptionImplCopyWith<$Res>
    implements $ExercisePrescriptionCopyWith<$Res> {
  factory _$$ExercisePrescriptionImplCopyWith(
    _$ExercisePrescriptionImpl value,
    $Res Function(_$ExercisePrescriptionImpl) then,
  ) = __$$ExercisePrescriptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int sets,
    @JsonKey(name: 'reps_min') int repsMin,
    @JsonKey(name: 'reps_max') int repsMax,
    int? rir,
    @JsonKey(name: 'rest_sec') int restSeconds,
  });
}

/// @nodoc
class __$$ExercisePrescriptionImplCopyWithImpl<$Res>
    extends _$ExercisePrescriptionCopyWithImpl<$Res, _$ExercisePrescriptionImpl>
    implements _$$ExercisePrescriptionImplCopyWith<$Res> {
  __$$ExercisePrescriptionImplCopyWithImpl(
    _$ExercisePrescriptionImpl _value,
    $Res Function(_$ExercisePrescriptionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExercisePrescription
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sets = null,
    Object? repsMin = null,
    Object? repsMax = null,
    Object? rir = freezed,
    Object? restSeconds = null,
  }) {
    return _then(
      _$ExercisePrescriptionImpl(
        sets: null == sets
            ? _value.sets
            : sets // ignore: cast_nullable_to_non_nullable
                  as int,
        repsMin: null == repsMin
            ? _value.repsMin
            : repsMin // ignore: cast_nullable_to_non_nullable
                  as int,
        repsMax: null == repsMax
            ? _value.repsMax
            : repsMax // ignore: cast_nullable_to_non_nullable
                  as int,
        rir: freezed == rir
            ? _value.rir
            : rir // ignore: cast_nullable_to_non_nullable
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
class _$ExercisePrescriptionImpl implements _ExercisePrescription {
  const _$ExercisePrescriptionImpl({
    required this.sets,
    @JsonKey(name: 'reps_min') required this.repsMin,
    @JsonKey(name: 'reps_max') required this.repsMax,
    this.rir,
    @JsonKey(name: 'rest_sec') required this.restSeconds,
  });

  factory _$ExercisePrescriptionImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExercisePrescriptionImplFromJson(json);

  @override
  final int sets;
  @override
  @JsonKey(name: 'reps_min')
  final int repsMin;
  @override
  @JsonKey(name: 'reps_max')
  final int repsMax;
  @override
  final int? rir;
  @override
  @JsonKey(name: 'rest_sec')
  final int restSeconds;

  @override
  String toString() {
    return 'ExercisePrescription(sets: $sets, repsMin: $repsMin, repsMax: $repsMax, rir: $rir, restSeconds: $restSeconds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExercisePrescriptionImpl &&
            (identical(other.sets, sets) || other.sets == sets) &&
            (identical(other.repsMin, repsMin) || other.repsMin == repsMin) &&
            (identical(other.repsMax, repsMax) || other.repsMax == repsMax) &&
            (identical(other.rir, rir) || other.rir == rir) &&
            (identical(other.restSeconds, restSeconds) ||
                other.restSeconds == restSeconds));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, sets, repsMin, repsMax, rir, restSeconds);

  /// Create a copy of ExercisePrescription
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExercisePrescriptionImplCopyWith<_$ExercisePrescriptionImpl>
  get copyWith =>
      __$$ExercisePrescriptionImplCopyWithImpl<_$ExercisePrescriptionImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ExercisePrescriptionImplToJson(this);
  }
}

abstract class _ExercisePrescription implements ExercisePrescription {
  const factory _ExercisePrescription({
    required final int sets,
    @JsonKey(name: 'reps_min') required final int repsMin,
    @JsonKey(name: 'reps_max') required final int repsMax,
    final int? rir,
    @JsonKey(name: 'rest_sec') required final int restSeconds,
  }) = _$ExercisePrescriptionImpl;

  factory _ExercisePrescription.fromJson(Map<String, dynamic> json) =
      _$ExercisePrescriptionImpl.fromJson;

  @override
  int get sets;
  @override
  @JsonKey(name: 'reps_min')
  int get repsMin;
  @override
  @JsonKey(name: 'reps_max')
  int get repsMax;
  @override
  int? get rir;
  @override
  @JsonKey(name: 'rest_sec')
  int get restSeconds;

  /// Create a copy of ExercisePrescription
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExercisePrescriptionImplCopyWith<_$ExercisePrescriptionImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ExerciseSlot _$ExerciseSlotFromJson(Map<String, dynamic> json) {
  return _ExerciseSlot.fromJson(json);
}

/// @nodoc
mixin _$ExerciseSlot {
  int get order => throw _privateConstructorUsedError;
  @JsonKey(name: 'movement_pattern')
  String get movementPattern => throw _privateConstructorUsedError;
  @JsonKey(unknownEnumValue: SlotRole.unknown)
  SlotRole get role => throw _privateConstructorUsedError;
  @JsonKey(name: 'selected_exercise')
  ScoredExercise? get selectedExercise => throw _privateConstructorUsedError;
  List<ScoredExercise> get alternatives => throw _privateConstructorUsedError;
  ExercisePrescription get prescription => throw _privateConstructorUsedError;

  /// Core slots only: backend variants for rep-based and timed exercises.
  @JsonKey(name: 'rep_prescription')
  ExercisePrescription? get repPrescription =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'time_prescription')
  ExercisePrescription? get timePrescription =>
      throw _privateConstructorUsedError;

  /// Serializes this ExerciseSlot to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExerciseSlot
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExerciseSlotCopyWith<ExerciseSlot> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExerciseSlotCopyWith<$Res> {
  factory $ExerciseSlotCopyWith(
    ExerciseSlot value,
    $Res Function(ExerciseSlot) then,
  ) = _$ExerciseSlotCopyWithImpl<$Res, ExerciseSlot>;
  @useResult
  $Res call({
    int order,
    @JsonKey(name: 'movement_pattern') String movementPattern,
    @JsonKey(unknownEnumValue: SlotRole.unknown) SlotRole role,
    @JsonKey(name: 'selected_exercise') ScoredExercise? selectedExercise,
    List<ScoredExercise> alternatives,
    ExercisePrescription prescription,
    @JsonKey(name: 'rep_prescription') ExercisePrescription? repPrescription,
    @JsonKey(name: 'time_prescription') ExercisePrescription? timePrescription,
  });

  $ScoredExerciseCopyWith<$Res>? get selectedExercise;
  $ExercisePrescriptionCopyWith<$Res> get prescription;
  $ExercisePrescriptionCopyWith<$Res>? get repPrescription;
  $ExercisePrescriptionCopyWith<$Res>? get timePrescription;
}

/// @nodoc
class _$ExerciseSlotCopyWithImpl<$Res, $Val extends ExerciseSlot>
    implements $ExerciseSlotCopyWith<$Res> {
  _$ExerciseSlotCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExerciseSlot
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? order = null,
    Object? movementPattern = null,
    Object? role = null,
    Object? selectedExercise = freezed,
    Object? alternatives = null,
    Object? prescription = null,
    Object? repPrescription = freezed,
    Object? timePrescription = freezed,
  }) {
    return _then(
      _value.copyWith(
            order: null == order
                ? _value.order
                : order // ignore: cast_nullable_to_non_nullable
                      as int,
            movementPattern: null == movementPattern
                ? _value.movementPattern
                : movementPattern // ignore: cast_nullable_to_non_nullable
                      as String,
            role: null == role
                ? _value.role
                : role // ignore: cast_nullable_to_non_nullable
                      as SlotRole,
            selectedExercise: freezed == selectedExercise
                ? _value.selectedExercise
                : selectedExercise // ignore: cast_nullable_to_non_nullable
                      as ScoredExercise?,
            alternatives: null == alternatives
                ? _value.alternatives
                : alternatives // ignore: cast_nullable_to_non_nullable
                      as List<ScoredExercise>,
            prescription: null == prescription
                ? _value.prescription
                : prescription // ignore: cast_nullable_to_non_nullable
                      as ExercisePrescription,
            repPrescription: freezed == repPrescription
                ? _value.repPrescription
                : repPrescription // ignore: cast_nullable_to_non_nullable
                      as ExercisePrescription?,
            timePrescription: freezed == timePrescription
                ? _value.timePrescription
                : timePrescription // ignore: cast_nullable_to_non_nullable
                      as ExercisePrescription?,
          )
          as $Val,
    );
  }

  /// Create a copy of ExerciseSlot
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ScoredExerciseCopyWith<$Res>? get selectedExercise {
    if (_value.selectedExercise == null) {
      return null;
    }

    return $ScoredExerciseCopyWith<$Res>(_value.selectedExercise!, (value) {
      return _then(_value.copyWith(selectedExercise: value) as $Val);
    });
  }

  /// Create a copy of ExerciseSlot
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ExercisePrescriptionCopyWith<$Res> get prescription {
    return $ExercisePrescriptionCopyWith<$Res>(_value.prescription, (value) {
      return _then(_value.copyWith(prescription: value) as $Val);
    });
  }

  /// Create a copy of ExerciseSlot
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ExercisePrescriptionCopyWith<$Res>? get repPrescription {
    if (_value.repPrescription == null) {
      return null;
    }

    return $ExercisePrescriptionCopyWith<$Res>(_value.repPrescription!, (
      value,
    ) {
      return _then(_value.copyWith(repPrescription: value) as $Val);
    });
  }

  /// Create a copy of ExerciseSlot
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ExercisePrescriptionCopyWith<$Res>? get timePrescription {
    if (_value.timePrescription == null) {
      return null;
    }

    return $ExercisePrescriptionCopyWith<$Res>(_value.timePrescription!, (
      value,
    ) {
      return _then(_value.copyWith(timePrescription: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ExerciseSlotImplCopyWith<$Res>
    implements $ExerciseSlotCopyWith<$Res> {
  factory _$$ExerciseSlotImplCopyWith(
    _$ExerciseSlotImpl value,
    $Res Function(_$ExerciseSlotImpl) then,
  ) = __$$ExerciseSlotImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int order,
    @JsonKey(name: 'movement_pattern') String movementPattern,
    @JsonKey(unknownEnumValue: SlotRole.unknown) SlotRole role,
    @JsonKey(name: 'selected_exercise') ScoredExercise? selectedExercise,
    List<ScoredExercise> alternatives,
    ExercisePrescription prescription,
    @JsonKey(name: 'rep_prescription') ExercisePrescription? repPrescription,
    @JsonKey(name: 'time_prescription') ExercisePrescription? timePrescription,
  });

  @override
  $ScoredExerciseCopyWith<$Res>? get selectedExercise;
  @override
  $ExercisePrescriptionCopyWith<$Res> get prescription;
  @override
  $ExercisePrescriptionCopyWith<$Res>? get repPrescription;
  @override
  $ExercisePrescriptionCopyWith<$Res>? get timePrescription;
}

/// @nodoc
class __$$ExerciseSlotImplCopyWithImpl<$Res>
    extends _$ExerciseSlotCopyWithImpl<$Res, _$ExerciseSlotImpl>
    implements _$$ExerciseSlotImplCopyWith<$Res> {
  __$$ExerciseSlotImplCopyWithImpl(
    _$ExerciseSlotImpl _value,
    $Res Function(_$ExerciseSlotImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExerciseSlot
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? order = null,
    Object? movementPattern = null,
    Object? role = null,
    Object? selectedExercise = freezed,
    Object? alternatives = null,
    Object? prescription = null,
    Object? repPrescription = freezed,
    Object? timePrescription = freezed,
  }) {
    return _then(
      _$ExerciseSlotImpl(
        order: null == order
            ? _value.order
            : order // ignore: cast_nullable_to_non_nullable
                  as int,
        movementPattern: null == movementPattern
            ? _value.movementPattern
            : movementPattern // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as SlotRole,
        selectedExercise: freezed == selectedExercise
            ? _value.selectedExercise
            : selectedExercise // ignore: cast_nullable_to_non_nullable
                  as ScoredExercise?,
        alternatives: null == alternatives
            ? _value._alternatives
            : alternatives // ignore: cast_nullable_to_non_nullable
                  as List<ScoredExercise>,
        prescription: null == prescription
            ? _value.prescription
            : prescription // ignore: cast_nullable_to_non_nullable
                  as ExercisePrescription,
        repPrescription: freezed == repPrescription
            ? _value.repPrescription
            : repPrescription // ignore: cast_nullable_to_non_nullable
                  as ExercisePrescription?,
        timePrescription: freezed == timePrescription
            ? _value.timePrescription
            : timePrescription // ignore: cast_nullable_to_non_nullable
                  as ExercisePrescription?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ExerciseSlotImpl extends _ExerciseSlot {
  const _$ExerciseSlotImpl({
    this.order = 0,
    @JsonKey(name: 'movement_pattern') required this.movementPattern,
    @JsonKey(unknownEnumValue: SlotRole.unknown) this.role = SlotRole.unknown,
    @JsonKey(name: 'selected_exercise') this.selectedExercise,
    final List<ScoredExercise> alternatives = const [],
    required this.prescription,
    @JsonKey(name: 'rep_prescription') this.repPrescription,
    @JsonKey(name: 'time_prescription') this.timePrescription,
  }) : _alternatives = alternatives,
       super._();

  factory _$ExerciseSlotImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExerciseSlotImplFromJson(json);

  @override
  @JsonKey()
  final int order;
  @override
  @JsonKey(name: 'movement_pattern')
  final String movementPattern;
  @override
  @JsonKey(unknownEnumValue: SlotRole.unknown)
  final SlotRole role;
  @override
  @JsonKey(name: 'selected_exercise')
  final ScoredExercise? selectedExercise;
  final List<ScoredExercise> _alternatives;
  @override
  @JsonKey()
  List<ScoredExercise> get alternatives {
    if (_alternatives is EqualUnmodifiableListView) return _alternatives;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_alternatives);
  }

  @override
  final ExercisePrescription prescription;

  /// Core slots only: backend variants for rep-based and timed exercises.
  @override
  @JsonKey(name: 'rep_prescription')
  final ExercisePrescription? repPrescription;
  @override
  @JsonKey(name: 'time_prescription')
  final ExercisePrescription? timePrescription;

  @override
  String toString() {
    return 'ExerciseSlot(order: $order, movementPattern: $movementPattern, role: $role, selectedExercise: $selectedExercise, alternatives: $alternatives, prescription: $prescription, repPrescription: $repPrescription, timePrescription: $timePrescription)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExerciseSlotImpl &&
            (identical(other.order, order) || other.order == order) &&
            (identical(other.movementPattern, movementPattern) ||
                other.movementPattern == movementPattern) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.selectedExercise, selectedExercise) ||
                other.selectedExercise == selectedExercise) &&
            const DeepCollectionEquality().equals(
              other._alternatives,
              _alternatives,
            ) &&
            (identical(other.prescription, prescription) ||
                other.prescription == prescription) &&
            (identical(other.repPrescription, repPrescription) ||
                other.repPrescription == repPrescription) &&
            (identical(other.timePrescription, timePrescription) ||
                other.timePrescription == timePrescription));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    order,
    movementPattern,
    role,
    selectedExercise,
    const DeepCollectionEquality().hash(_alternatives),
    prescription,
    repPrescription,
    timePrescription,
  );

  /// Create a copy of ExerciseSlot
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExerciseSlotImplCopyWith<_$ExerciseSlotImpl> get copyWith =>
      __$$ExerciseSlotImplCopyWithImpl<_$ExerciseSlotImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ExerciseSlotImplToJson(this);
  }
}

abstract class _ExerciseSlot extends ExerciseSlot {
  const factory _ExerciseSlot({
    final int order,
    @JsonKey(name: 'movement_pattern') required final String movementPattern,
    @JsonKey(unknownEnumValue: SlotRole.unknown) final SlotRole role,
    @JsonKey(name: 'selected_exercise') final ScoredExercise? selectedExercise,
    final List<ScoredExercise> alternatives,
    required final ExercisePrescription prescription,
    @JsonKey(name: 'rep_prescription')
    final ExercisePrescription? repPrescription,
    @JsonKey(name: 'time_prescription')
    final ExercisePrescription? timePrescription,
  }) = _$ExerciseSlotImpl;
  const _ExerciseSlot._() : super._();

  factory _ExerciseSlot.fromJson(Map<String, dynamic> json) =
      _$ExerciseSlotImpl.fromJson;

  @override
  int get order;
  @override
  @JsonKey(name: 'movement_pattern')
  String get movementPattern;
  @override
  @JsonKey(unknownEnumValue: SlotRole.unknown)
  SlotRole get role;
  @override
  @JsonKey(name: 'selected_exercise')
  ScoredExercise? get selectedExercise;
  @override
  List<ScoredExercise> get alternatives;
  @override
  ExercisePrescription get prescription;

  /// Core slots only: backend variants for rep-based and timed exercises.
  @override
  @JsonKey(name: 'rep_prescription')
  ExercisePrescription? get repPrescription;
  @override
  @JsonKey(name: 'time_prescription')
  ExercisePrescription? get timePrescription;

  /// Create a copy of ExerciseSlot
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExerciseSlotImplCopyWith<_$ExerciseSlotImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TrainingDay _$TrainingDayFromJson(Map<String, dynamic> json) {
  return _TrainingDay.fromJson(json);
}

/// @nodoc
mixin _$TrainingDay {
  @JsonKey(name: 'day_number')
  int get dayNumber => throw _privateConstructorUsedError;
  @JsonKey(name: 'week_day')
  int? get weekDay => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  List<ExerciseSlot> get slots => throw _privateConstructorUsedError;

  /// Serializes this TrainingDay to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TrainingDay
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TrainingDayCopyWith<TrainingDay> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TrainingDayCopyWith<$Res> {
  factory $TrainingDayCopyWith(
    TrainingDay value,
    $Res Function(TrainingDay) then,
  ) = _$TrainingDayCopyWithImpl<$Res, TrainingDay>;
  @useResult
  $Res call({
    @JsonKey(name: 'day_number') int dayNumber,
    @JsonKey(name: 'week_day') int? weekDay,
    String name,
    List<ExerciseSlot> slots,
  });
}

/// @nodoc
class _$TrainingDayCopyWithImpl<$Res, $Val extends TrainingDay>
    implements $TrainingDayCopyWith<$Res> {
  _$TrainingDayCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TrainingDay
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dayNumber = null,
    Object? weekDay = freezed,
    Object? name = null,
    Object? slots = null,
  }) {
    return _then(
      _value.copyWith(
            dayNumber: null == dayNumber
                ? _value.dayNumber
                : dayNumber // ignore: cast_nullable_to_non_nullable
                      as int,
            weekDay: freezed == weekDay
                ? _value.weekDay
                : weekDay // ignore: cast_nullable_to_non_nullable
                      as int?,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            slots: null == slots
                ? _value.slots
                : slots // ignore: cast_nullable_to_non_nullable
                      as List<ExerciseSlot>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TrainingDayImplCopyWith<$Res>
    implements $TrainingDayCopyWith<$Res> {
  factory _$$TrainingDayImplCopyWith(
    _$TrainingDayImpl value,
    $Res Function(_$TrainingDayImpl) then,
  ) = __$$TrainingDayImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'day_number') int dayNumber,
    @JsonKey(name: 'week_day') int? weekDay,
    String name,
    List<ExerciseSlot> slots,
  });
}

/// @nodoc
class __$$TrainingDayImplCopyWithImpl<$Res>
    extends _$TrainingDayCopyWithImpl<$Res, _$TrainingDayImpl>
    implements _$$TrainingDayImplCopyWith<$Res> {
  __$$TrainingDayImplCopyWithImpl(
    _$TrainingDayImpl _value,
    $Res Function(_$TrainingDayImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TrainingDay
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dayNumber = null,
    Object? weekDay = freezed,
    Object? name = null,
    Object? slots = null,
  }) {
    return _then(
      _$TrainingDayImpl(
        dayNumber: null == dayNumber
            ? _value.dayNumber
            : dayNumber // ignore: cast_nullable_to_non_nullable
                  as int,
        weekDay: freezed == weekDay
            ? _value.weekDay
            : weekDay // ignore: cast_nullable_to_non_nullable
                  as int?,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        slots: null == slots
            ? _value._slots
            : slots // ignore: cast_nullable_to_non_nullable
                  as List<ExerciseSlot>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TrainingDayImpl implements _TrainingDay {
  const _$TrainingDayImpl({
    @JsonKey(name: 'day_number') required this.dayNumber,
    @JsonKey(name: 'week_day') this.weekDay,
    required this.name,
    required final List<ExerciseSlot> slots,
  }) : _slots = slots;

  factory _$TrainingDayImpl.fromJson(Map<String, dynamic> json) =>
      _$$TrainingDayImplFromJson(json);

  @override
  @JsonKey(name: 'day_number')
  final int dayNumber;
  @override
  @JsonKey(name: 'week_day')
  final int? weekDay;
  @override
  final String name;
  final List<ExerciseSlot> _slots;
  @override
  List<ExerciseSlot> get slots {
    if (_slots is EqualUnmodifiableListView) return _slots;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_slots);
  }

  @override
  String toString() {
    return 'TrainingDay(dayNumber: $dayNumber, weekDay: $weekDay, name: $name, slots: $slots)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TrainingDayImpl &&
            (identical(other.dayNumber, dayNumber) ||
                other.dayNumber == dayNumber) &&
            (identical(other.weekDay, weekDay) || other.weekDay == weekDay) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(other._slots, _slots));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    dayNumber,
    weekDay,
    name,
    const DeepCollectionEquality().hash(_slots),
  );

  /// Create a copy of TrainingDay
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TrainingDayImplCopyWith<_$TrainingDayImpl> get copyWith =>
      __$$TrainingDayImplCopyWithImpl<_$TrainingDayImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TrainingDayImplToJson(this);
  }
}

abstract class _TrainingDay implements TrainingDay {
  const factory _TrainingDay({
    @JsonKey(name: 'day_number') required final int dayNumber,
    @JsonKey(name: 'week_day') final int? weekDay,
    required final String name,
    required final List<ExerciseSlot> slots,
  }) = _$TrainingDayImpl;

  factory _TrainingDay.fromJson(Map<String, dynamic> json) =
      _$TrainingDayImpl.fromJson;

  @override
  @JsonKey(name: 'day_number')
  int get dayNumber;
  @override
  @JsonKey(name: 'week_day')
  int? get weekDay;
  @override
  String get name;
  @override
  List<ExerciseSlot> get slots;

  /// Create a copy of TrainingDay
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TrainingDayImplCopyWith<_$TrainingDayImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

GeneratedPlan _$GeneratedPlanFromJson(Map<String, dynamic> json) {
  return _GeneratedPlan.fromJson(json);
}

/// @nodoc
mixin _$GeneratedPlan {
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'days_per_week')
  int get daysPerWeek => throw _privateConstructorUsedError;
  @JsonKey(name: 'experience_level')
  String get experienceLevel => throw _privateConstructorUsedError;

  /// `hypertrophy` or `strength`; drives the volume targets.
  String? get goal => throw _privateConstructorUsedError;
  @JsonKey(name: 'split_name')
  String get splitName => throw _privateConstructorUsedError;
  @JsonKey(name: 'recommended_schedule')
  List<ScheduleDay> get recommendedSchedule =>
      throw _privateConstructorUsedError;
  List<TrainingDay> get days => throw _privateConstructorUsedError;

  /// Serializes this GeneratedPlan to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GeneratedPlan
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GeneratedPlanCopyWith<GeneratedPlan> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GeneratedPlanCopyWith<$Res> {
  factory $GeneratedPlanCopyWith(
    GeneratedPlan value,
    $Res Function(GeneratedPlan) then,
  ) = _$GeneratedPlanCopyWithImpl<$Res, GeneratedPlan>;
  @useResult
  $Res call({
    String name,
    @JsonKey(name: 'days_per_week') int daysPerWeek,
    @JsonKey(name: 'experience_level') String experienceLevel,
    String? goal,
    @JsonKey(name: 'split_name') String splitName,
    @JsonKey(name: 'recommended_schedule')
    List<ScheduleDay> recommendedSchedule,
    List<TrainingDay> days,
  });
}

/// @nodoc
class _$GeneratedPlanCopyWithImpl<$Res, $Val extends GeneratedPlan>
    implements $GeneratedPlanCopyWith<$Res> {
  _$GeneratedPlanCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GeneratedPlan
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? daysPerWeek = null,
    Object? experienceLevel = null,
    Object? goal = freezed,
    Object? splitName = null,
    Object? recommendedSchedule = null,
    Object? days = null,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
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
            splitName: null == splitName
                ? _value.splitName
                : splitName // ignore: cast_nullable_to_non_nullable
                      as String,
            recommendedSchedule: null == recommendedSchedule
                ? _value.recommendedSchedule
                : recommendedSchedule // ignore: cast_nullable_to_non_nullable
                      as List<ScheduleDay>,
            days: null == days
                ? _value.days
                : days // ignore: cast_nullable_to_non_nullable
                      as List<TrainingDay>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GeneratedPlanImplCopyWith<$Res>
    implements $GeneratedPlanCopyWith<$Res> {
  factory _$$GeneratedPlanImplCopyWith(
    _$GeneratedPlanImpl value,
    $Res Function(_$GeneratedPlanImpl) then,
  ) = __$$GeneratedPlanImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    @JsonKey(name: 'days_per_week') int daysPerWeek,
    @JsonKey(name: 'experience_level') String experienceLevel,
    String? goal,
    @JsonKey(name: 'split_name') String splitName,
    @JsonKey(name: 'recommended_schedule')
    List<ScheduleDay> recommendedSchedule,
    List<TrainingDay> days,
  });
}

/// @nodoc
class __$$GeneratedPlanImplCopyWithImpl<$Res>
    extends _$GeneratedPlanCopyWithImpl<$Res, _$GeneratedPlanImpl>
    implements _$$GeneratedPlanImplCopyWith<$Res> {
  __$$GeneratedPlanImplCopyWithImpl(
    _$GeneratedPlanImpl _value,
    $Res Function(_$GeneratedPlanImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GeneratedPlan
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? daysPerWeek = null,
    Object? experienceLevel = null,
    Object? goal = freezed,
    Object? splitName = null,
    Object? recommendedSchedule = null,
    Object? days = null,
  }) {
    return _then(
      _$GeneratedPlanImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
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
        splitName: null == splitName
            ? _value.splitName
            : splitName // ignore: cast_nullable_to_non_nullable
                  as String,
        recommendedSchedule: null == recommendedSchedule
            ? _value._recommendedSchedule
            : recommendedSchedule // ignore: cast_nullable_to_non_nullable
                  as List<ScheduleDay>,
        days: null == days
            ? _value._days
            : days // ignore: cast_nullable_to_non_nullable
                  as List<TrainingDay>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$GeneratedPlanImpl extends _GeneratedPlan {
  const _$GeneratedPlanImpl({
    required this.name,
    @JsonKey(name: 'days_per_week') required this.daysPerWeek,
    @JsonKey(name: 'experience_level') required this.experienceLevel,
    this.goal,
    @JsonKey(name: 'split_name') this.splitName = '',
    @JsonKey(name: 'recommended_schedule')
    final List<ScheduleDay> recommendedSchedule = const [],
    required final List<TrainingDay> days,
  }) : _recommendedSchedule = recommendedSchedule,
       _days = days,
       super._();

  factory _$GeneratedPlanImpl.fromJson(Map<String, dynamic> json) =>
      _$$GeneratedPlanImplFromJson(json);

  @override
  final String name;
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
  @JsonKey(name: 'split_name')
  final String splitName;
  final List<ScheduleDay> _recommendedSchedule;
  @override
  @JsonKey(name: 'recommended_schedule')
  List<ScheduleDay> get recommendedSchedule {
    if (_recommendedSchedule is EqualUnmodifiableListView)
      return _recommendedSchedule;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recommendedSchedule);
  }

  final List<TrainingDay> _days;
  @override
  List<TrainingDay> get days {
    if (_days is EqualUnmodifiableListView) return _days;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_days);
  }

  @override
  String toString() {
    return 'GeneratedPlan(name: $name, daysPerWeek: $daysPerWeek, experienceLevel: $experienceLevel, goal: $goal, splitName: $splitName, recommendedSchedule: $recommendedSchedule, days: $days)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GeneratedPlanImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.daysPerWeek, daysPerWeek) ||
                other.daysPerWeek == daysPerWeek) &&
            (identical(other.experienceLevel, experienceLevel) ||
                other.experienceLevel == experienceLevel) &&
            (identical(other.goal, goal) || other.goal == goal) &&
            (identical(other.splitName, splitName) ||
                other.splitName == splitName) &&
            const DeepCollectionEquality().equals(
              other._recommendedSchedule,
              _recommendedSchedule,
            ) &&
            const DeepCollectionEquality().equals(other._days, _days));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    daysPerWeek,
    experienceLevel,
    goal,
    splitName,
    const DeepCollectionEquality().hash(_recommendedSchedule),
    const DeepCollectionEquality().hash(_days),
  );

  /// Create a copy of GeneratedPlan
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GeneratedPlanImplCopyWith<_$GeneratedPlanImpl> get copyWith =>
      __$$GeneratedPlanImplCopyWithImpl<_$GeneratedPlanImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GeneratedPlanImplToJson(this);
  }
}

abstract class _GeneratedPlan extends GeneratedPlan {
  const factory _GeneratedPlan({
    required final String name,
    @JsonKey(name: 'days_per_week') required final int daysPerWeek,
    @JsonKey(name: 'experience_level') required final String experienceLevel,
    final String? goal,
    @JsonKey(name: 'split_name') final String splitName,
    @JsonKey(name: 'recommended_schedule')
    final List<ScheduleDay> recommendedSchedule,
    required final List<TrainingDay> days,
  }) = _$GeneratedPlanImpl;
  const _GeneratedPlan._() : super._();

  factory _GeneratedPlan.fromJson(Map<String, dynamic> json) =
      _$GeneratedPlanImpl.fromJson;

  @override
  String get name;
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
  @JsonKey(name: 'split_name')
  String get splitName;
  @override
  @JsonKey(name: 'recommended_schedule')
  List<ScheduleDay> get recommendedSchedule;
  @override
  List<TrainingDay> get days;

  /// Create a copy of GeneratedPlan
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GeneratedPlanImplCopyWith<_$GeneratedPlanImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
