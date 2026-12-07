// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'plan_volume.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

VolumeSession _$VolumeSessionFromJson(Map<String, dynamic> json) {
  return _VolumeSession.fromJson(json);
}

/// @nodoc
mixin _$VolumeSession {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  /// Serializes this VolumeSession to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of VolumeSession
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VolumeSessionCopyWith<VolumeSession> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VolumeSessionCopyWith<$Res> {
  factory $VolumeSessionCopyWith(
    VolumeSession value,
    $Res Function(VolumeSession) then,
  ) = _$VolumeSessionCopyWithImpl<$Res, VolumeSession>;
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class _$VolumeSessionCopyWithImpl<$Res, $Val extends VolumeSession>
    implements $VolumeSessionCopyWith<$Res> {
  _$VolumeSessionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VolumeSession
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null}) {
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$VolumeSessionImplCopyWith<$Res>
    implements $VolumeSessionCopyWith<$Res> {
  factory _$$VolumeSessionImplCopyWith(
    _$VolumeSessionImpl value,
    $Res Function(_$VolumeSessionImpl) then,
  ) = __$$VolumeSessionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class __$$VolumeSessionImplCopyWithImpl<$Res>
    extends _$VolumeSessionCopyWithImpl<$Res, _$VolumeSessionImpl>
    implements _$$VolumeSessionImplCopyWith<$Res> {
  __$$VolumeSessionImplCopyWithImpl(
    _$VolumeSessionImpl _value,
    $Res Function(_$VolumeSessionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VolumeSession
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null}) {
    return _then(
      _$VolumeSessionImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$VolumeSessionImpl implements _VolumeSession {
  const _$VolumeSessionImpl({required this.id, required this.name});

  factory _$VolumeSessionImpl.fromJson(Map<String, dynamic> json) =>
      _$$VolumeSessionImplFromJson(json);

  @override
  final int id;
  @override
  final String name;

  @override
  String toString() {
    return 'VolumeSession(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VolumeSessionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  /// Create a copy of VolumeSession
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VolumeSessionImplCopyWith<_$VolumeSessionImpl> get copyWith =>
      __$$VolumeSessionImplCopyWithImpl<_$VolumeSessionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VolumeSessionImplToJson(this);
  }
}

abstract class _VolumeSession implements VolumeSession {
  const factory _VolumeSession({
    required final int id,
    required final String name,
  }) = _$VolumeSessionImpl;

  factory _VolumeSession.fromJson(Map<String, dynamic> json) =
      _$VolumeSessionImpl.fromJson;

  @override
  int get id;
  @override
  String get name;

  /// Create a copy of VolumeSession
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VolumeSessionImplCopyWith<_$VolumeSessionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SessionVolume _$SessionVolumeFromJson(Map<String, dynamic> json) {
  return _SessionVolume.fromJson(json);
}

/// @nodoc
mixin _$SessionVolume {
  @JsonKey(name: 'session_id')
  int get sessionId => throw _privateConstructorUsedError;

  /// Effective sets: direct sets count 1, indirect sets 0.5.
  double get sets => throw _privateConstructorUsedError;
  @JsonKey(unknownEnumValue: VolumeStatus.unknown)
  VolumeStatus get status => throw _privateConstructorUsedError;
  double get intensity => throw _privateConstructorUsedError;
  bool get trained => throw _privateConstructorUsedError;

  /// Serializes this SessionVolume to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SessionVolume
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SessionVolumeCopyWith<SessionVolume> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SessionVolumeCopyWith<$Res> {
  factory $SessionVolumeCopyWith(
    SessionVolume value,
    $Res Function(SessionVolume) then,
  ) = _$SessionVolumeCopyWithImpl<$Res, SessionVolume>;
  @useResult
  $Res call({
    @JsonKey(name: 'session_id') int sessionId,
    double sets,
    @JsonKey(unknownEnumValue: VolumeStatus.unknown) VolumeStatus status,
    double intensity,
    bool trained,
  });
}

/// @nodoc
class _$SessionVolumeCopyWithImpl<$Res, $Val extends SessionVolume>
    implements $SessionVolumeCopyWith<$Res> {
  _$SessionVolumeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SessionVolume
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? sets = null,
    Object? status = null,
    Object? intensity = null,
    Object? trained = null,
  }) {
    return _then(
      _value.copyWith(
            sessionId: null == sessionId
                ? _value.sessionId
                : sessionId // ignore: cast_nullable_to_non_nullable
                      as int,
            sets: null == sets
                ? _value.sets
                : sets // ignore: cast_nullable_to_non_nullable
                      as double,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as VolumeStatus,
            intensity: null == intensity
                ? _value.intensity
                : intensity // ignore: cast_nullable_to_non_nullable
                      as double,
            trained: null == trained
                ? _value.trained
                : trained // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SessionVolumeImplCopyWith<$Res>
    implements $SessionVolumeCopyWith<$Res> {
  factory _$$SessionVolumeImplCopyWith(
    _$SessionVolumeImpl value,
    $Res Function(_$SessionVolumeImpl) then,
  ) = __$$SessionVolumeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'session_id') int sessionId,
    double sets,
    @JsonKey(unknownEnumValue: VolumeStatus.unknown) VolumeStatus status,
    double intensity,
    bool trained,
  });
}

/// @nodoc
class __$$SessionVolumeImplCopyWithImpl<$Res>
    extends _$SessionVolumeCopyWithImpl<$Res, _$SessionVolumeImpl>
    implements _$$SessionVolumeImplCopyWith<$Res> {
  __$$SessionVolumeImplCopyWithImpl(
    _$SessionVolumeImpl _value,
    $Res Function(_$SessionVolumeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SessionVolume
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? sets = null,
    Object? status = null,
    Object? intensity = null,
    Object? trained = null,
  }) {
    return _then(
      _$SessionVolumeImpl(
        sessionId: null == sessionId
            ? _value.sessionId
            : sessionId // ignore: cast_nullable_to_non_nullable
                  as int,
        sets: null == sets
            ? _value.sets
            : sets // ignore: cast_nullable_to_non_nullable
                  as double,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as VolumeStatus,
        intensity: null == intensity
            ? _value.intensity
            : intensity // ignore: cast_nullable_to_non_nullable
                  as double,
        trained: null == trained
            ? _value.trained
            : trained // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SessionVolumeImpl implements _SessionVolume {
  const _$SessionVolumeImpl({
    @JsonKey(name: 'session_id') required this.sessionId,
    required this.sets,
    @JsonKey(unknownEnumValue: VolumeStatus.unknown)
    this.status = VolumeStatus.unknown,
    this.intensity = 0,
    this.trained = false,
  });

  factory _$SessionVolumeImpl.fromJson(Map<String, dynamic> json) =>
      _$$SessionVolumeImplFromJson(json);

  @override
  @JsonKey(name: 'session_id')
  final int sessionId;

  /// Effective sets: direct sets count 1, indirect sets 0.5.
  @override
  final double sets;
  @override
  @JsonKey(unknownEnumValue: VolumeStatus.unknown)
  final VolumeStatus status;
  @override
  @JsonKey()
  final double intensity;
  @override
  @JsonKey()
  final bool trained;

  @override
  String toString() {
    return 'SessionVolume(sessionId: $sessionId, sets: $sets, status: $status, intensity: $intensity, trained: $trained)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SessionVolumeImpl &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            (identical(other.sets, sets) || other.sets == sets) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.intensity, intensity) ||
                other.intensity == intensity) &&
            (identical(other.trained, trained) || other.trained == trained));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, sessionId, sets, status, intensity, trained);

  /// Create a copy of SessionVolume
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SessionVolumeImplCopyWith<_$SessionVolumeImpl> get copyWith =>
      __$$SessionVolumeImplCopyWithImpl<_$SessionVolumeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SessionVolumeImplToJson(this);
  }
}

abstract class _SessionVolume implements SessionVolume {
  const factory _SessionVolume({
    @JsonKey(name: 'session_id') required final int sessionId,
    required final double sets,
    @JsonKey(unknownEnumValue: VolumeStatus.unknown) final VolumeStatus status,
    final double intensity,
    final bool trained,
  }) = _$SessionVolumeImpl;

  factory _SessionVolume.fromJson(Map<String, dynamic> json) =
      _$SessionVolumeImpl.fromJson;

  @override
  @JsonKey(name: 'session_id')
  int get sessionId;

  /// Effective sets: direct sets count 1, indirect sets 0.5.
  @override
  double get sets;
  @override
  @JsonKey(unknownEnumValue: VolumeStatus.unknown)
  VolumeStatus get status;
  @override
  double get intensity;
  @override
  bool get trained;

  /// Create a copy of SessionVolume
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SessionVolumeImplCopyWith<_$SessionVolumeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MuscleTarget _$MuscleTargetFromJson(Map<String, dynamic> json) {
  return _MuscleTarget.fromJson(json);
}

/// @nodoc
mixin _$MuscleTarget {
  @JsonKey(name: 'weekly_min')
  double get weeklyMin => throw _privateConstructorUsedError;
  @JsonKey(name: 'weekly_ideal')
  double get weeklyIdeal => throw _privateConstructorUsedError;
  @JsonKey(name: 'weekly_max')
  double get weeklyMax => throw _privateConstructorUsedError;
  @JsonKey(name: 'session_min')
  double get sessionMin => throw _privateConstructorUsedError;
  @JsonKey(name: 'session_ideal')
  double get sessionIdeal => throw _privateConstructorUsedError;
  @JsonKey(name: 'session_max')
  double get sessionMax => throw _privateConstructorUsedError;
  @JsonKey(name: 'freq_min')
  int get freqMin => throw _privateConstructorUsedError;
  @JsonKey(name: 'freq_max')
  int get freqMax => throw _privateConstructorUsedError;

  /// Serializes this MuscleTarget to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MuscleTarget
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MuscleTargetCopyWith<MuscleTarget> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MuscleTargetCopyWith<$Res> {
  factory $MuscleTargetCopyWith(
    MuscleTarget value,
    $Res Function(MuscleTarget) then,
  ) = _$MuscleTargetCopyWithImpl<$Res, MuscleTarget>;
  @useResult
  $Res call({
    @JsonKey(name: 'weekly_min') double weeklyMin,
    @JsonKey(name: 'weekly_ideal') double weeklyIdeal,
    @JsonKey(name: 'weekly_max') double weeklyMax,
    @JsonKey(name: 'session_min') double sessionMin,
    @JsonKey(name: 'session_ideal') double sessionIdeal,
    @JsonKey(name: 'session_max') double sessionMax,
    @JsonKey(name: 'freq_min') int freqMin,
    @JsonKey(name: 'freq_max') int freqMax,
  });
}

/// @nodoc
class _$MuscleTargetCopyWithImpl<$Res, $Val extends MuscleTarget>
    implements $MuscleTargetCopyWith<$Res> {
  _$MuscleTargetCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MuscleTarget
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weeklyMin = null,
    Object? weeklyIdeal = null,
    Object? weeklyMax = null,
    Object? sessionMin = null,
    Object? sessionIdeal = null,
    Object? sessionMax = null,
    Object? freqMin = null,
    Object? freqMax = null,
  }) {
    return _then(
      _value.copyWith(
            weeklyMin: null == weeklyMin
                ? _value.weeklyMin
                : weeklyMin // ignore: cast_nullable_to_non_nullable
                      as double,
            weeklyIdeal: null == weeklyIdeal
                ? _value.weeklyIdeal
                : weeklyIdeal // ignore: cast_nullable_to_non_nullable
                      as double,
            weeklyMax: null == weeklyMax
                ? _value.weeklyMax
                : weeklyMax // ignore: cast_nullable_to_non_nullable
                      as double,
            sessionMin: null == sessionMin
                ? _value.sessionMin
                : sessionMin // ignore: cast_nullable_to_non_nullable
                      as double,
            sessionIdeal: null == sessionIdeal
                ? _value.sessionIdeal
                : sessionIdeal // ignore: cast_nullable_to_non_nullable
                      as double,
            sessionMax: null == sessionMax
                ? _value.sessionMax
                : sessionMax // ignore: cast_nullable_to_non_nullable
                      as double,
            freqMin: null == freqMin
                ? _value.freqMin
                : freqMin // ignore: cast_nullable_to_non_nullable
                      as int,
            freqMax: null == freqMax
                ? _value.freqMax
                : freqMax // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MuscleTargetImplCopyWith<$Res>
    implements $MuscleTargetCopyWith<$Res> {
  factory _$$MuscleTargetImplCopyWith(
    _$MuscleTargetImpl value,
    $Res Function(_$MuscleTargetImpl) then,
  ) = __$$MuscleTargetImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'weekly_min') double weeklyMin,
    @JsonKey(name: 'weekly_ideal') double weeklyIdeal,
    @JsonKey(name: 'weekly_max') double weeklyMax,
    @JsonKey(name: 'session_min') double sessionMin,
    @JsonKey(name: 'session_ideal') double sessionIdeal,
    @JsonKey(name: 'session_max') double sessionMax,
    @JsonKey(name: 'freq_min') int freqMin,
    @JsonKey(name: 'freq_max') int freqMax,
  });
}

/// @nodoc
class __$$MuscleTargetImplCopyWithImpl<$Res>
    extends _$MuscleTargetCopyWithImpl<$Res, _$MuscleTargetImpl>
    implements _$$MuscleTargetImplCopyWith<$Res> {
  __$$MuscleTargetImplCopyWithImpl(
    _$MuscleTargetImpl _value,
    $Res Function(_$MuscleTargetImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MuscleTarget
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weeklyMin = null,
    Object? weeklyIdeal = null,
    Object? weeklyMax = null,
    Object? sessionMin = null,
    Object? sessionIdeal = null,
    Object? sessionMax = null,
    Object? freqMin = null,
    Object? freqMax = null,
  }) {
    return _then(
      _$MuscleTargetImpl(
        weeklyMin: null == weeklyMin
            ? _value.weeklyMin
            : weeklyMin // ignore: cast_nullable_to_non_nullable
                  as double,
        weeklyIdeal: null == weeklyIdeal
            ? _value.weeklyIdeal
            : weeklyIdeal // ignore: cast_nullable_to_non_nullable
                  as double,
        weeklyMax: null == weeklyMax
            ? _value.weeklyMax
            : weeklyMax // ignore: cast_nullable_to_non_nullable
                  as double,
        sessionMin: null == sessionMin
            ? _value.sessionMin
            : sessionMin // ignore: cast_nullable_to_non_nullable
                  as double,
        sessionIdeal: null == sessionIdeal
            ? _value.sessionIdeal
            : sessionIdeal // ignore: cast_nullable_to_non_nullable
                  as double,
        sessionMax: null == sessionMax
            ? _value.sessionMax
            : sessionMax // ignore: cast_nullable_to_non_nullable
                  as double,
        freqMin: null == freqMin
            ? _value.freqMin
            : freqMin // ignore: cast_nullable_to_non_nullable
                  as int,
        freqMax: null == freqMax
            ? _value.freqMax
            : freqMax // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MuscleTargetImpl implements _MuscleTarget {
  const _$MuscleTargetImpl({
    @JsonKey(name: 'weekly_min') required this.weeklyMin,
    @JsonKey(name: 'weekly_ideal') required this.weeklyIdeal,
    @JsonKey(name: 'weekly_max') required this.weeklyMax,
    @JsonKey(name: 'session_min') required this.sessionMin,
    @JsonKey(name: 'session_ideal') required this.sessionIdeal,
    @JsonKey(name: 'session_max') required this.sessionMax,
    @JsonKey(name: 'freq_min') required this.freqMin,
    @JsonKey(name: 'freq_max') required this.freqMax,
  });

  factory _$MuscleTargetImpl.fromJson(Map<String, dynamic> json) =>
      _$$MuscleTargetImplFromJson(json);

  @override
  @JsonKey(name: 'weekly_min')
  final double weeklyMin;
  @override
  @JsonKey(name: 'weekly_ideal')
  final double weeklyIdeal;
  @override
  @JsonKey(name: 'weekly_max')
  final double weeklyMax;
  @override
  @JsonKey(name: 'session_min')
  final double sessionMin;
  @override
  @JsonKey(name: 'session_ideal')
  final double sessionIdeal;
  @override
  @JsonKey(name: 'session_max')
  final double sessionMax;
  @override
  @JsonKey(name: 'freq_min')
  final int freqMin;
  @override
  @JsonKey(name: 'freq_max')
  final int freqMax;

  @override
  String toString() {
    return 'MuscleTarget(weeklyMin: $weeklyMin, weeklyIdeal: $weeklyIdeal, weeklyMax: $weeklyMax, sessionMin: $sessionMin, sessionIdeal: $sessionIdeal, sessionMax: $sessionMax, freqMin: $freqMin, freqMax: $freqMax)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MuscleTargetImpl &&
            (identical(other.weeklyMin, weeklyMin) ||
                other.weeklyMin == weeklyMin) &&
            (identical(other.weeklyIdeal, weeklyIdeal) ||
                other.weeklyIdeal == weeklyIdeal) &&
            (identical(other.weeklyMax, weeklyMax) ||
                other.weeklyMax == weeklyMax) &&
            (identical(other.sessionMin, sessionMin) ||
                other.sessionMin == sessionMin) &&
            (identical(other.sessionIdeal, sessionIdeal) ||
                other.sessionIdeal == sessionIdeal) &&
            (identical(other.sessionMax, sessionMax) ||
                other.sessionMax == sessionMax) &&
            (identical(other.freqMin, freqMin) || other.freqMin == freqMin) &&
            (identical(other.freqMax, freqMax) || other.freqMax == freqMax));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    weeklyMin,
    weeklyIdeal,
    weeklyMax,
    sessionMin,
    sessionIdeal,
    sessionMax,
    freqMin,
    freqMax,
  );

  /// Create a copy of MuscleTarget
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MuscleTargetImplCopyWith<_$MuscleTargetImpl> get copyWith =>
      __$$MuscleTargetImplCopyWithImpl<_$MuscleTargetImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MuscleTargetImplToJson(this);
  }
}

abstract class _MuscleTarget implements MuscleTarget {
  const factory _MuscleTarget({
    @JsonKey(name: 'weekly_min') required final double weeklyMin,
    @JsonKey(name: 'weekly_ideal') required final double weeklyIdeal,
    @JsonKey(name: 'weekly_max') required final double weeklyMax,
    @JsonKey(name: 'session_min') required final double sessionMin,
    @JsonKey(name: 'session_ideal') required final double sessionIdeal,
    @JsonKey(name: 'session_max') required final double sessionMax,
    @JsonKey(name: 'freq_min') required final int freqMin,
    @JsonKey(name: 'freq_max') required final int freqMax,
  }) = _$MuscleTargetImpl;

  factory _MuscleTarget.fromJson(Map<String, dynamic> json) =
      _$MuscleTargetImpl.fromJson;

  @override
  @JsonKey(name: 'weekly_min')
  double get weeklyMin;
  @override
  @JsonKey(name: 'weekly_ideal')
  double get weeklyIdeal;
  @override
  @JsonKey(name: 'weekly_max')
  double get weeklyMax;
  @override
  @JsonKey(name: 'session_min')
  double get sessionMin;
  @override
  @JsonKey(name: 'session_ideal')
  double get sessionIdeal;
  @override
  @JsonKey(name: 'session_max')
  double get sessionMax;
  @override
  @JsonKey(name: 'freq_min')
  int get freqMin;
  @override
  @JsonKey(name: 'freq_max')
  int get freqMax;

  /// Create a copy of MuscleTarget
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MuscleTargetImplCopyWith<_$MuscleTargetImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MuscleContribution _$MuscleContributionFromJson(Map<String, dynamic> json) {
  return _MuscleContribution.fromJson(json);
}

/// @nodoc
mixin _$MuscleContribution {
  @JsonKey(name: 'exercise_id')
  int get exerciseId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  double get sets => throw _privateConstructorUsedError;
  bool get direct => throw _privateConstructorUsedError;

  /// Serializes this MuscleContribution to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MuscleContribution
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MuscleContributionCopyWith<MuscleContribution> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MuscleContributionCopyWith<$Res> {
  factory $MuscleContributionCopyWith(
    MuscleContribution value,
    $Res Function(MuscleContribution) then,
  ) = _$MuscleContributionCopyWithImpl<$Res, MuscleContribution>;
  @useResult
  $Res call({
    @JsonKey(name: 'exercise_id') int exerciseId,
    String name,
    double sets,
    bool direct,
  });
}

/// @nodoc
class _$MuscleContributionCopyWithImpl<$Res, $Val extends MuscleContribution>
    implements $MuscleContributionCopyWith<$Res> {
  _$MuscleContributionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MuscleContribution
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? exerciseId = null,
    Object? name = null,
    Object? sets = null,
    Object? direct = null,
  }) {
    return _then(
      _value.copyWith(
            exerciseId: null == exerciseId
                ? _value.exerciseId
                : exerciseId // ignore: cast_nullable_to_non_nullable
                      as int,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            sets: null == sets
                ? _value.sets
                : sets // ignore: cast_nullable_to_non_nullable
                      as double,
            direct: null == direct
                ? _value.direct
                : direct // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MuscleContributionImplCopyWith<$Res>
    implements $MuscleContributionCopyWith<$Res> {
  factory _$$MuscleContributionImplCopyWith(
    _$MuscleContributionImpl value,
    $Res Function(_$MuscleContributionImpl) then,
  ) = __$$MuscleContributionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'exercise_id') int exerciseId,
    String name,
    double sets,
    bool direct,
  });
}

/// @nodoc
class __$$MuscleContributionImplCopyWithImpl<$Res>
    extends _$MuscleContributionCopyWithImpl<$Res, _$MuscleContributionImpl>
    implements _$$MuscleContributionImplCopyWith<$Res> {
  __$$MuscleContributionImplCopyWithImpl(
    _$MuscleContributionImpl _value,
    $Res Function(_$MuscleContributionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MuscleContribution
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? exerciseId = null,
    Object? name = null,
    Object? sets = null,
    Object? direct = null,
  }) {
    return _then(
      _$MuscleContributionImpl(
        exerciseId: null == exerciseId
            ? _value.exerciseId
            : exerciseId // ignore: cast_nullable_to_non_nullable
                  as int,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        sets: null == sets
            ? _value.sets
            : sets // ignore: cast_nullable_to_non_nullable
                  as double,
        direct: null == direct
            ? _value.direct
            : direct // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MuscleContributionImpl implements _MuscleContribution {
  const _$MuscleContributionImpl({
    @JsonKey(name: 'exercise_id') required this.exerciseId,
    required this.name,
    required this.sets,
    this.direct = true,
  });

  factory _$MuscleContributionImpl.fromJson(Map<String, dynamic> json) =>
      _$$MuscleContributionImplFromJson(json);

  @override
  @JsonKey(name: 'exercise_id')
  final int exerciseId;
  @override
  final String name;
  @override
  final double sets;
  @override
  @JsonKey()
  final bool direct;

  @override
  String toString() {
    return 'MuscleContribution(exerciseId: $exerciseId, name: $name, sets: $sets, direct: $direct)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MuscleContributionImpl &&
            (identical(other.exerciseId, exerciseId) ||
                other.exerciseId == exerciseId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.sets, sets) || other.sets == sets) &&
            (identical(other.direct, direct) || other.direct == direct));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, exerciseId, name, sets, direct);

  /// Create a copy of MuscleContribution
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MuscleContributionImplCopyWith<_$MuscleContributionImpl> get copyWith =>
      __$$MuscleContributionImplCopyWithImpl<_$MuscleContributionImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MuscleContributionImplToJson(this);
  }
}

abstract class _MuscleContribution implements MuscleContribution {
  const factory _MuscleContribution({
    @JsonKey(name: 'exercise_id') required final int exerciseId,
    required final String name,
    required final double sets,
    final bool direct,
  }) = _$MuscleContributionImpl;

  factory _MuscleContribution.fromJson(Map<String, dynamic> json) =
      _$MuscleContributionImpl.fromJson;

  @override
  @JsonKey(name: 'exercise_id')
  int get exerciseId;
  @override
  String get name;
  @override
  double get sets;
  @override
  bool get direct;

  /// Create a copy of MuscleContribution
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MuscleContributionImplCopyWith<_$MuscleContributionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MuscleVolume _$MuscleVolumeFromJson(Map<String, dynamic> json) {
  return _MuscleVolume.fromJson(json);
}

/// @nodoc
mixin _$MuscleVolume {
  String get group => throw _privateConstructorUsedError;
  @JsonKey(name: 'weekly_sets')
  double get weeklySets => throw _privateConstructorUsedError;
  @JsonKey(name: 'direct_sets')
  double get directSets => throw _privateConstructorUsedError;
  @JsonKey(name: 'indirect_sets')
  double get indirectSets => throw _privateConstructorUsedError;
  int get frequency => throw _privateConstructorUsedError;
  @JsonKey(unknownEnumValue: VolumeStatus.unknown)
  VolumeStatus get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'per_session')
  List<SessionVolume> get perSession => throw _privateConstructorUsedError;
  MuscleTarget get target => throw _privateConstructorUsedError;
  List<MuscleContribution> get contributions =>
      throw _privateConstructorUsedError;

  /// Serializes this MuscleVolume to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MuscleVolume
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MuscleVolumeCopyWith<MuscleVolume> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MuscleVolumeCopyWith<$Res> {
  factory $MuscleVolumeCopyWith(
    MuscleVolume value,
    $Res Function(MuscleVolume) then,
  ) = _$MuscleVolumeCopyWithImpl<$Res, MuscleVolume>;
  @useResult
  $Res call({
    String group,
    @JsonKey(name: 'weekly_sets') double weeklySets,
    @JsonKey(name: 'direct_sets') double directSets,
    @JsonKey(name: 'indirect_sets') double indirectSets,
    int frequency,
    @JsonKey(unknownEnumValue: VolumeStatus.unknown) VolumeStatus status,
    @JsonKey(name: 'per_session') List<SessionVolume> perSession,
    MuscleTarget target,
    List<MuscleContribution> contributions,
  });

  $MuscleTargetCopyWith<$Res> get target;
}

/// @nodoc
class _$MuscleVolumeCopyWithImpl<$Res, $Val extends MuscleVolume>
    implements $MuscleVolumeCopyWith<$Res> {
  _$MuscleVolumeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MuscleVolume
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? group = null,
    Object? weeklySets = null,
    Object? directSets = null,
    Object? indirectSets = null,
    Object? frequency = null,
    Object? status = null,
    Object? perSession = null,
    Object? target = null,
    Object? contributions = null,
  }) {
    return _then(
      _value.copyWith(
            group: null == group
                ? _value.group
                : group // ignore: cast_nullable_to_non_nullable
                      as String,
            weeklySets: null == weeklySets
                ? _value.weeklySets
                : weeklySets // ignore: cast_nullable_to_non_nullable
                      as double,
            directSets: null == directSets
                ? _value.directSets
                : directSets // ignore: cast_nullable_to_non_nullable
                      as double,
            indirectSets: null == indirectSets
                ? _value.indirectSets
                : indirectSets // ignore: cast_nullable_to_non_nullable
                      as double,
            frequency: null == frequency
                ? _value.frequency
                : frequency // ignore: cast_nullable_to_non_nullable
                      as int,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as VolumeStatus,
            perSession: null == perSession
                ? _value.perSession
                : perSession // ignore: cast_nullable_to_non_nullable
                      as List<SessionVolume>,
            target: null == target
                ? _value.target
                : target // ignore: cast_nullable_to_non_nullable
                      as MuscleTarget,
            contributions: null == contributions
                ? _value.contributions
                : contributions // ignore: cast_nullable_to_non_nullable
                      as List<MuscleContribution>,
          )
          as $Val,
    );
  }

  /// Create a copy of MuscleVolume
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MuscleTargetCopyWith<$Res> get target {
    return $MuscleTargetCopyWith<$Res>(_value.target, (value) {
      return _then(_value.copyWith(target: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MuscleVolumeImplCopyWith<$Res>
    implements $MuscleVolumeCopyWith<$Res> {
  factory _$$MuscleVolumeImplCopyWith(
    _$MuscleVolumeImpl value,
    $Res Function(_$MuscleVolumeImpl) then,
  ) = __$$MuscleVolumeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String group,
    @JsonKey(name: 'weekly_sets') double weeklySets,
    @JsonKey(name: 'direct_sets') double directSets,
    @JsonKey(name: 'indirect_sets') double indirectSets,
    int frequency,
    @JsonKey(unknownEnumValue: VolumeStatus.unknown) VolumeStatus status,
    @JsonKey(name: 'per_session') List<SessionVolume> perSession,
    MuscleTarget target,
    List<MuscleContribution> contributions,
  });

  @override
  $MuscleTargetCopyWith<$Res> get target;
}

/// @nodoc
class __$$MuscleVolumeImplCopyWithImpl<$Res>
    extends _$MuscleVolumeCopyWithImpl<$Res, _$MuscleVolumeImpl>
    implements _$$MuscleVolumeImplCopyWith<$Res> {
  __$$MuscleVolumeImplCopyWithImpl(
    _$MuscleVolumeImpl _value,
    $Res Function(_$MuscleVolumeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MuscleVolume
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? group = null,
    Object? weeklySets = null,
    Object? directSets = null,
    Object? indirectSets = null,
    Object? frequency = null,
    Object? status = null,
    Object? perSession = null,
    Object? target = null,
    Object? contributions = null,
  }) {
    return _then(
      _$MuscleVolumeImpl(
        group: null == group
            ? _value.group
            : group // ignore: cast_nullable_to_non_nullable
                  as String,
        weeklySets: null == weeklySets
            ? _value.weeklySets
            : weeklySets // ignore: cast_nullable_to_non_nullable
                  as double,
        directSets: null == directSets
            ? _value.directSets
            : directSets // ignore: cast_nullable_to_non_nullable
                  as double,
        indirectSets: null == indirectSets
            ? _value.indirectSets
            : indirectSets // ignore: cast_nullable_to_non_nullable
                  as double,
        frequency: null == frequency
            ? _value.frequency
            : frequency // ignore: cast_nullable_to_non_nullable
                  as int,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as VolumeStatus,
        perSession: null == perSession
            ? _value._perSession
            : perSession // ignore: cast_nullable_to_non_nullable
                  as List<SessionVolume>,
        target: null == target
            ? _value.target
            : target // ignore: cast_nullable_to_non_nullable
                  as MuscleTarget,
        contributions: null == contributions
            ? _value._contributions
            : contributions // ignore: cast_nullable_to_non_nullable
                  as List<MuscleContribution>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MuscleVolumeImpl implements _MuscleVolume {
  const _$MuscleVolumeImpl({
    required this.group,
    @JsonKey(name: 'weekly_sets') required this.weeklySets,
    @JsonKey(name: 'direct_sets') this.directSets = 0,
    @JsonKey(name: 'indirect_sets') this.indirectSets = 0,
    required this.frequency,
    @JsonKey(unknownEnumValue: VolumeStatus.unknown)
    this.status = VolumeStatus.unknown,
    @JsonKey(name: 'per_session')
    final List<SessionVolume> perSession = const [],
    required this.target,
    final List<MuscleContribution> contributions = const [],
  }) : _perSession = perSession,
       _contributions = contributions;

  factory _$MuscleVolumeImpl.fromJson(Map<String, dynamic> json) =>
      _$$MuscleVolumeImplFromJson(json);

  @override
  final String group;
  @override
  @JsonKey(name: 'weekly_sets')
  final double weeklySets;
  @override
  @JsonKey(name: 'direct_sets')
  final double directSets;
  @override
  @JsonKey(name: 'indirect_sets')
  final double indirectSets;
  @override
  final int frequency;
  @override
  @JsonKey(unknownEnumValue: VolumeStatus.unknown)
  final VolumeStatus status;
  final List<SessionVolume> _perSession;
  @override
  @JsonKey(name: 'per_session')
  List<SessionVolume> get perSession {
    if (_perSession is EqualUnmodifiableListView) return _perSession;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_perSession);
  }

  @override
  final MuscleTarget target;
  final List<MuscleContribution> _contributions;
  @override
  @JsonKey()
  List<MuscleContribution> get contributions {
    if (_contributions is EqualUnmodifiableListView) return _contributions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_contributions);
  }

  @override
  String toString() {
    return 'MuscleVolume(group: $group, weeklySets: $weeklySets, directSets: $directSets, indirectSets: $indirectSets, frequency: $frequency, status: $status, perSession: $perSession, target: $target, contributions: $contributions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MuscleVolumeImpl &&
            (identical(other.group, group) || other.group == group) &&
            (identical(other.weeklySets, weeklySets) ||
                other.weeklySets == weeklySets) &&
            (identical(other.directSets, directSets) ||
                other.directSets == directSets) &&
            (identical(other.indirectSets, indirectSets) ||
                other.indirectSets == indirectSets) &&
            (identical(other.frequency, frequency) ||
                other.frequency == frequency) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(
              other._perSession,
              _perSession,
            ) &&
            (identical(other.target, target) || other.target == target) &&
            const DeepCollectionEquality().equals(
              other._contributions,
              _contributions,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    group,
    weeklySets,
    directSets,
    indirectSets,
    frequency,
    status,
    const DeepCollectionEquality().hash(_perSession),
    target,
    const DeepCollectionEquality().hash(_contributions),
  );

  /// Create a copy of MuscleVolume
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MuscleVolumeImplCopyWith<_$MuscleVolumeImpl> get copyWith =>
      __$$MuscleVolumeImplCopyWithImpl<_$MuscleVolumeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MuscleVolumeImplToJson(this);
  }
}

abstract class _MuscleVolume implements MuscleVolume {
  const factory _MuscleVolume({
    required final String group,
    @JsonKey(name: 'weekly_sets') required final double weeklySets,
    @JsonKey(name: 'direct_sets') final double directSets,
    @JsonKey(name: 'indirect_sets') final double indirectSets,
    required final int frequency,
    @JsonKey(unknownEnumValue: VolumeStatus.unknown) final VolumeStatus status,
    @JsonKey(name: 'per_session') final List<SessionVolume> perSession,
    required final MuscleTarget target,
    final List<MuscleContribution> contributions,
  }) = _$MuscleVolumeImpl;

  factory _MuscleVolume.fromJson(Map<String, dynamic> json) =
      _$MuscleVolumeImpl.fromJson;

  @override
  String get group;
  @override
  @JsonKey(name: 'weekly_sets')
  double get weeklySets;
  @override
  @JsonKey(name: 'direct_sets')
  double get directSets;
  @override
  @JsonKey(name: 'indirect_sets')
  double get indirectSets;
  @override
  int get frequency;
  @override
  @JsonKey(unknownEnumValue: VolumeStatus.unknown)
  VolumeStatus get status;
  @override
  @JsonKey(name: 'per_session')
  List<SessionVolume> get perSession;
  @override
  MuscleTarget get target;
  @override
  List<MuscleContribution> get contributions;

  /// Create a copy of MuscleVolume
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MuscleVolumeImplCopyWith<_$MuscleVolumeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

GroupVolume _$GroupVolumeFromJson(Map<String, dynamic> json) {
  return _GroupVolume.fromJson(json);
}

/// @nodoc
mixin _$GroupVolume {
  @JsonKey(name: 'weekly_sets')
  double get weeklySets => throw _privateConstructorUsedError;
  int get frequency => throw _privateConstructorUsedError;
  @JsonKey(unknownEnumValue: VolumeStatus.unknown)
  VolumeStatus get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'per_session')
  List<SessionVolume> get perSession => throw _privateConstructorUsedError;
  MuscleTarget get target => throw _privateConstructorUsedError;

  /// Serializes this GroupVolume to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GroupVolume
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GroupVolumeCopyWith<GroupVolume> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GroupVolumeCopyWith<$Res> {
  factory $GroupVolumeCopyWith(
    GroupVolume value,
    $Res Function(GroupVolume) then,
  ) = _$GroupVolumeCopyWithImpl<$Res, GroupVolume>;
  @useResult
  $Res call({
    @JsonKey(name: 'weekly_sets') double weeklySets,
    int frequency,
    @JsonKey(unknownEnumValue: VolumeStatus.unknown) VolumeStatus status,
    @JsonKey(name: 'per_session') List<SessionVolume> perSession,
    MuscleTarget target,
  });

  $MuscleTargetCopyWith<$Res> get target;
}

/// @nodoc
class _$GroupVolumeCopyWithImpl<$Res, $Val extends GroupVolume>
    implements $GroupVolumeCopyWith<$Res> {
  _$GroupVolumeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GroupVolume
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weeklySets = null,
    Object? frequency = null,
    Object? status = null,
    Object? perSession = null,
    Object? target = null,
  }) {
    return _then(
      _value.copyWith(
            weeklySets: null == weeklySets
                ? _value.weeklySets
                : weeklySets // ignore: cast_nullable_to_non_nullable
                      as double,
            frequency: null == frequency
                ? _value.frequency
                : frequency // ignore: cast_nullable_to_non_nullable
                      as int,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as VolumeStatus,
            perSession: null == perSession
                ? _value.perSession
                : perSession // ignore: cast_nullable_to_non_nullable
                      as List<SessionVolume>,
            target: null == target
                ? _value.target
                : target // ignore: cast_nullable_to_non_nullable
                      as MuscleTarget,
          )
          as $Val,
    );
  }

  /// Create a copy of GroupVolume
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MuscleTargetCopyWith<$Res> get target {
    return $MuscleTargetCopyWith<$Res>(_value.target, (value) {
      return _then(_value.copyWith(target: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GroupVolumeImplCopyWith<$Res>
    implements $GroupVolumeCopyWith<$Res> {
  factory _$$GroupVolumeImplCopyWith(
    _$GroupVolumeImpl value,
    $Res Function(_$GroupVolumeImpl) then,
  ) = __$$GroupVolumeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'weekly_sets') double weeklySets,
    int frequency,
    @JsonKey(unknownEnumValue: VolumeStatus.unknown) VolumeStatus status,
    @JsonKey(name: 'per_session') List<SessionVolume> perSession,
    MuscleTarget target,
  });

  @override
  $MuscleTargetCopyWith<$Res> get target;
}

/// @nodoc
class __$$GroupVolumeImplCopyWithImpl<$Res>
    extends _$GroupVolumeCopyWithImpl<$Res, _$GroupVolumeImpl>
    implements _$$GroupVolumeImplCopyWith<$Res> {
  __$$GroupVolumeImplCopyWithImpl(
    _$GroupVolumeImpl _value,
    $Res Function(_$GroupVolumeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GroupVolume
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weeklySets = null,
    Object? frequency = null,
    Object? status = null,
    Object? perSession = null,
    Object? target = null,
  }) {
    return _then(
      _$GroupVolumeImpl(
        weeklySets: null == weeklySets
            ? _value.weeklySets
            : weeklySets // ignore: cast_nullable_to_non_nullable
                  as double,
        frequency: null == frequency
            ? _value.frequency
            : frequency // ignore: cast_nullable_to_non_nullable
                  as int,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as VolumeStatus,
        perSession: null == perSession
            ? _value._perSession
            : perSession // ignore: cast_nullable_to_non_nullable
                  as List<SessionVolume>,
        target: null == target
            ? _value.target
            : target // ignore: cast_nullable_to_non_nullable
                  as MuscleTarget,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$GroupVolumeImpl implements _GroupVolume {
  const _$GroupVolumeImpl({
    @JsonKey(name: 'weekly_sets') required this.weeklySets,
    this.frequency = 0,
    @JsonKey(unknownEnumValue: VolumeStatus.unknown)
    this.status = VolumeStatus.unknown,
    @JsonKey(name: 'per_session')
    final List<SessionVolume> perSession = const [],
    required this.target,
  }) : _perSession = perSession;

  factory _$GroupVolumeImpl.fromJson(Map<String, dynamic> json) =>
      _$$GroupVolumeImplFromJson(json);

  @override
  @JsonKey(name: 'weekly_sets')
  final double weeklySets;
  @override
  @JsonKey()
  final int frequency;
  @override
  @JsonKey(unknownEnumValue: VolumeStatus.unknown)
  final VolumeStatus status;
  final List<SessionVolume> _perSession;
  @override
  @JsonKey(name: 'per_session')
  List<SessionVolume> get perSession {
    if (_perSession is EqualUnmodifiableListView) return _perSession;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_perSession);
  }

  @override
  final MuscleTarget target;

  @override
  String toString() {
    return 'GroupVolume(weeklySets: $weeklySets, frequency: $frequency, status: $status, perSession: $perSession, target: $target)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GroupVolumeImpl &&
            (identical(other.weeklySets, weeklySets) ||
                other.weeklySets == weeklySets) &&
            (identical(other.frequency, frequency) ||
                other.frequency == frequency) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(
              other._perSession,
              _perSession,
            ) &&
            (identical(other.target, target) || other.target == target));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    weeklySets,
    frequency,
    status,
    const DeepCollectionEquality().hash(_perSession),
    target,
  );

  /// Create a copy of GroupVolume
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GroupVolumeImplCopyWith<_$GroupVolumeImpl> get copyWith =>
      __$$GroupVolumeImplCopyWithImpl<_$GroupVolumeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GroupVolumeImplToJson(this);
  }
}

abstract class _GroupVolume implements GroupVolume {
  const factory _GroupVolume({
    @JsonKey(name: 'weekly_sets') required final double weeklySets,
    final int frequency,
    @JsonKey(unknownEnumValue: VolumeStatus.unknown) final VolumeStatus status,
    @JsonKey(name: 'per_session') final List<SessionVolume> perSession,
    required final MuscleTarget target,
  }) = _$GroupVolumeImpl;

  factory _GroupVolume.fromJson(Map<String, dynamic> json) =
      _$GroupVolumeImpl.fromJson;

  @override
  @JsonKey(name: 'weekly_sets')
  double get weeklySets;
  @override
  int get frequency;
  @override
  @JsonKey(unknownEnumValue: VolumeStatus.unknown)
  VolumeStatus get status;
  @override
  @JsonKey(name: 'per_session')
  List<SessionVolume> get perSession;
  @override
  MuscleTarget get target;

  /// Create a copy of GroupVolume
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GroupVolumeImplCopyWith<_$GroupVolumeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

VolumeWarning _$VolumeWarningFromJson(Map<String, dynamic> json) {
  return _VolumeWarning.fromJson(json);
}

/// @nodoc
mixin _$VolumeWarning {
  String get code => throw _privateConstructorUsedError;
  String get muscle => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  /// Serializes this VolumeWarning to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of VolumeWarning
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VolumeWarningCopyWith<VolumeWarning> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VolumeWarningCopyWith<$Res> {
  factory $VolumeWarningCopyWith(
    VolumeWarning value,
    $Res Function(VolumeWarning) then,
  ) = _$VolumeWarningCopyWithImpl<$Res, VolumeWarning>;
  @useResult
  $Res call({String code, String muscle, String message});
}

/// @nodoc
class _$VolumeWarningCopyWithImpl<$Res, $Val extends VolumeWarning>
    implements $VolumeWarningCopyWith<$Res> {
  _$VolumeWarningCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VolumeWarning
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? muscle = null,
    Object? message = null,
  }) {
    return _then(
      _value.copyWith(
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as String,
            muscle: null == muscle
                ? _value.muscle
                : muscle // ignore: cast_nullable_to_non_nullable
                      as String,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$VolumeWarningImplCopyWith<$Res>
    implements $VolumeWarningCopyWith<$Res> {
  factory _$$VolumeWarningImplCopyWith(
    _$VolumeWarningImpl value,
    $Res Function(_$VolumeWarningImpl) then,
  ) = __$$VolumeWarningImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String code, String muscle, String message});
}

/// @nodoc
class __$$VolumeWarningImplCopyWithImpl<$Res>
    extends _$VolumeWarningCopyWithImpl<$Res, _$VolumeWarningImpl>
    implements _$$VolumeWarningImplCopyWith<$Res> {
  __$$VolumeWarningImplCopyWithImpl(
    _$VolumeWarningImpl _value,
    $Res Function(_$VolumeWarningImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VolumeWarning
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? muscle = null,
    Object? message = null,
  }) {
    return _then(
      _$VolumeWarningImpl(
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
        muscle: null == muscle
            ? _value.muscle
            : muscle // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$VolumeWarningImpl implements _VolumeWarning {
  const _$VolumeWarningImpl({
    required this.code,
    required this.muscle,
    required this.message,
  });

  factory _$VolumeWarningImpl.fromJson(Map<String, dynamic> json) =>
      _$$VolumeWarningImplFromJson(json);

  @override
  final String code;
  @override
  final String muscle;
  @override
  final String message;

  @override
  String toString() {
    return 'VolumeWarning(code: $code, muscle: $muscle, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VolumeWarningImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.muscle, muscle) || other.muscle == muscle) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, code, muscle, message);

  /// Create a copy of VolumeWarning
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VolumeWarningImplCopyWith<_$VolumeWarningImpl> get copyWith =>
      __$$VolumeWarningImplCopyWithImpl<_$VolumeWarningImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VolumeWarningImplToJson(this);
  }
}

abstract class _VolumeWarning implements VolumeWarning {
  const factory _VolumeWarning({
    required final String code,
    required final String muscle,
    required final String message,
  }) = _$VolumeWarningImpl;

  factory _VolumeWarning.fromJson(Map<String, dynamic> json) =
      _$VolumeWarningImpl.fromJson;

  @override
  String get code;
  @override
  String get muscle;
  @override
  String get message;

  /// Create a copy of VolumeWarning
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VolumeWarningImplCopyWith<_$VolumeWarningImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PlanVolume _$PlanVolumeFromJson(Map<String, dynamic> json) {
  return _PlanVolume.fromJson(json);
}

/// @nodoc
mixin _$PlanVolume {
  List<VolumeSession> get sessions => throw _privateConstructorUsedError;

  /// Ordered by muscle group (backend order is preserved).
  Map<String, MuscleVolume> get muscles => throw _privateConstructorUsedError;

  /// Group totals without double counting (only `back` today).
  Map<String, GroupVolume> get groups => throw _privateConstructorUsedError;
  List<VolumeWarning> get warnings => throw _privateConstructorUsedError;

  /// Serializes this PlanVolume to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PlanVolume
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PlanVolumeCopyWith<PlanVolume> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlanVolumeCopyWith<$Res> {
  factory $PlanVolumeCopyWith(
    PlanVolume value,
    $Res Function(PlanVolume) then,
  ) = _$PlanVolumeCopyWithImpl<$Res, PlanVolume>;
  @useResult
  $Res call({
    List<VolumeSession> sessions,
    Map<String, MuscleVolume> muscles,
    Map<String, GroupVolume> groups,
    List<VolumeWarning> warnings,
  });
}

/// @nodoc
class _$PlanVolumeCopyWithImpl<$Res, $Val extends PlanVolume>
    implements $PlanVolumeCopyWith<$Res> {
  _$PlanVolumeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PlanVolume
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessions = null,
    Object? muscles = null,
    Object? groups = null,
    Object? warnings = null,
  }) {
    return _then(
      _value.copyWith(
            sessions: null == sessions
                ? _value.sessions
                : sessions // ignore: cast_nullable_to_non_nullable
                      as List<VolumeSession>,
            muscles: null == muscles
                ? _value.muscles
                : muscles // ignore: cast_nullable_to_non_nullable
                      as Map<String, MuscleVolume>,
            groups: null == groups
                ? _value.groups
                : groups // ignore: cast_nullable_to_non_nullable
                      as Map<String, GroupVolume>,
            warnings: null == warnings
                ? _value.warnings
                : warnings // ignore: cast_nullable_to_non_nullable
                      as List<VolumeWarning>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PlanVolumeImplCopyWith<$Res>
    implements $PlanVolumeCopyWith<$Res> {
  factory _$$PlanVolumeImplCopyWith(
    _$PlanVolumeImpl value,
    $Res Function(_$PlanVolumeImpl) then,
  ) = __$$PlanVolumeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<VolumeSession> sessions,
    Map<String, MuscleVolume> muscles,
    Map<String, GroupVolume> groups,
    List<VolumeWarning> warnings,
  });
}

/// @nodoc
class __$$PlanVolumeImplCopyWithImpl<$Res>
    extends _$PlanVolumeCopyWithImpl<$Res, _$PlanVolumeImpl>
    implements _$$PlanVolumeImplCopyWith<$Res> {
  __$$PlanVolumeImplCopyWithImpl(
    _$PlanVolumeImpl _value,
    $Res Function(_$PlanVolumeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PlanVolume
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessions = null,
    Object? muscles = null,
    Object? groups = null,
    Object? warnings = null,
  }) {
    return _then(
      _$PlanVolumeImpl(
        sessions: null == sessions
            ? _value._sessions
            : sessions // ignore: cast_nullable_to_non_nullable
                  as List<VolumeSession>,
        muscles: null == muscles
            ? _value._muscles
            : muscles // ignore: cast_nullable_to_non_nullable
                  as Map<String, MuscleVolume>,
        groups: null == groups
            ? _value._groups
            : groups // ignore: cast_nullable_to_non_nullable
                  as Map<String, GroupVolume>,
        warnings: null == warnings
            ? _value._warnings
            : warnings // ignore: cast_nullable_to_non_nullable
                  as List<VolumeWarning>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PlanVolumeImpl extends _PlanVolume {
  const _$PlanVolumeImpl({
    final List<VolumeSession> sessions = const [],
    final Map<String, MuscleVolume> muscles = const {},
    final Map<String, GroupVolume> groups = const {},
    final List<VolumeWarning> warnings = const [],
  }) : _sessions = sessions,
       _muscles = muscles,
       _groups = groups,
       _warnings = warnings,
       super._();

  factory _$PlanVolumeImpl.fromJson(Map<String, dynamic> json) =>
      _$$PlanVolumeImplFromJson(json);

  final List<VolumeSession> _sessions;
  @override
  @JsonKey()
  List<VolumeSession> get sessions {
    if (_sessions is EqualUnmodifiableListView) return _sessions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sessions);
  }

  /// Ordered by muscle group (backend order is preserved).
  final Map<String, MuscleVolume> _muscles;

  /// Ordered by muscle group (backend order is preserved).
  @override
  @JsonKey()
  Map<String, MuscleVolume> get muscles {
    if (_muscles is EqualUnmodifiableMapView) return _muscles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_muscles);
  }

  /// Group totals without double counting (only `back` today).
  final Map<String, GroupVolume> _groups;

  /// Group totals without double counting (only `back` today).
  @override
  @JsonKey()
  Map<String, GroupVolume> get groups {
    if (_groups is EqualUnmodifiableMapView) return _groups;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_groups);
  }

  final List<VolumeWarning> _warnings;
  @override
  @JsonKey()
  List<VolumeWarning> get warnings {
    if (_warnings is EqualUnmodifiableListView) return _warnings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_warnings);
  }

  @override
  String toString() {
    return 'PlanVolume(sessions: $sessions, muscles: $muscles, groups: $groups, warnings: $warnings)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlanVolumeImpl &&
            const DeepCollectionEquality().equals(other._sessions, _sessions) &&
            const DeepCollectionEquality().equals(other._muscles, _muscles) &&
            const DeepCollectionEquality().equals(other._groups, _groups) &&
            const DeepCollectionEquality().equals(other._warnings, _warnings));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_sessions),
    const DeepCollectionEquality().hash(_muscles),
    const DeepCollectionEquality().hash(_groups),
    const DeepCollectionEquality().hash(_warnings),
  );

  /// Create a copy of PlanVolume
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PlanVolumeImplCopyWith<_$PlanVolumeImpl> get copyWith =>
      __$$PlanVolumeImplCopyWithImpl<_$PlanVolumeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PlanVolumeImplToJson(this);
  }
}

abstract class _PlanVolume extends PlanVolume {
  const factory _PlanVolume({
    final List<VolumeSession> sessions,
    final Map<String, MuscleVolume> muscles,
    final Map<String, GroupVolume> groups,
    final List<VolumeWarning> warnings,
  }) = _$PlanVolumeImpl;
  const _PlanVolume._() : super._();

  factory _PlanVolume.fromJson(Map<String, dynamic> json) =
      _$PlanVolumeImpl.fromJson;

  @override
  List<VolumeSession> get sessions;

  /// Ordered by muscle group (backend order is preserved).
  @override
  Map<String, MuscleVolume> get muscles;

  /// Group totals without double counting (only `back` today).
  @override
  Map<String, GroupVolume> get groups;
  @override
  List<VolumeWarning> get warnings;

  /// Create a copy of PlanVolume
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PlanVolumeImplCopyWith<_$PlanVolumeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
