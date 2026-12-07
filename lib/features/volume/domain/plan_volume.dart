import 'package:freezed_annotation/freezed_annotation.dart';

part 'plan_volume.freezed.dart';
part 'plan_volume.g.dart';

/// Rating of a muscle's volume against its target. Unknown values from a
/// newer backend fall back to [VolumeStatus.unknown] instead of crashing.
@JsonEnum()
enum VolumeStatus { low, ok, high, unknown }

@freezed
class VolumeSession with _$VolumeSession {
  const factory VolumeSession({required int id, required String name}) =
      _VolumeSession;

  factory VolumeSession.fromJson(Map<String, dynamic> json) =>
      _$VolumeSessionFromJson(json);
}

@freezed
class SessionVolume with _$SessionVolume {
  const factory SessionVolume({
    @JsonKey(name: 'session_id') required int sessionId,

    /// Effective sets: direct sets count 1, indirect sets 0.5.
    required double sets,
    @JsonKey(unknownEnumValue: VolumeStatus.unknown)
    @Default(VolumeStatus.unknown)
    VolumeStatus status,
    @Default(0) double intensity,
    @Default(false) bool trained,
  }) = _SessionVolume;

  factory SessionVolume.fromJson(Map<String, dynamic> json) =>
      _$SessionVolumeFromJson(json);
}

@freezed
class MuscleTarget with _$MuscleTarget {
  const factory MuscleTarget({
    @JsonKey(name: 'weekly_min') required double weeklyMin,
    @JsonKey(name: 'weekly_ideal') required double weeklyIdeal,
    @JsonKey(name: 'weekly_max') required double weeklyMax,
    @JsonKey(name: 'session_min') required double sessionMin,
    @JsonKey(name: 'session_ideal') required double sessionIdeal,
    @JsonKey(name: 'session_max') required double sessionMax,
    @JsonKey(name: 'freq_min') required int freqMin,
    @JsonKey(name: 'freq_max') required int freqMax,
  }) = _MuscleTarget;

  factory MuscleTarget.fromJson(Map<String, dynamic> json) =>
      _$MuscleTargetFromJson(json);
}

@freezed
class MuscleContribution with _$MuscleContribution {
  const factory MuscleContribution({
    @JsonKey(name: 'exercise_id') required int exerciseId,
    required String name,
    required double sets,
    @Default(true) bool direct,
  }) = _MuscleContribution;

  factory MuscleContribution.fromJson(Map<String, dynamic> json) =>
      _$MuscleContributionFromJson(json);
}

@freezed
class MuscleVolume with _$MuscleVolume {
  const factory MuscleVolume({
    required String group,
    @JsonKey(name: 'weekly_sets') required double weeklySets,
    @JsonKey(name: 'direct_sets') @Default(0) double directSets,
    @JsonKey(name: 'indirect_sets') @Default(0) double indirectSets,
    required int frequency,
    @JsonKey(unknownEnumValue: VolumeStatus.unknown)
    @Default(VolumeStatus.unknown)
    VolumeStatus status,
    @JsonKey(name: 'per_session') @Default([]) List<SessionVolume> perSession,
    required MuscleTarget target,
    @Default([]) List<MuscleContribution> contributions,
  }) = _MuscleVolume;

  factory MuscleVolume.fromJson(Map<String, dynamic> json) =>
      _$MuscleVolumeFromJson(json);
}

/// A muscle group rated as a whole (e.g. back): every exercise counts once,
/// with its highest weight among the group's muscles, so the total is not
/// the sum of the group's muscle rows.
@freezed
class GroupVolume with _$GroupVolume {
  const factory GroupVolume({
    @JsonKey(name: 'weekly_sets') required double weeklySets,
    @Default(0) int frequency,
    @JsonKey(unknownEnumValue: VolumeStatus.unknown)
    @Default(VolumeStatus.unknown)
    VolumeStatus status,
    @JsonKey(name: 'per_session') @Default([]) List<SessionVolume> perSession,
    required MuscleTarget target,
  }) = _GroupVolume;

  factory GroupVolume.fromJson(Map<String, dynamic> json) =>
      _$GroupVolumeFromJson(json);
}

@freezed
class VolumeWarning with _$VolumeWarning {
  const factory VolumeWarning({
    required String code,
    required String muscle,
    required String message,
  }) = _VolumeWarning;

  factory VolumeWarning.fromJson(Map<String, dynamic> json) =>
      _$VolumeWarningFromJson(json);
}

@freezed
class PlanVolume with _$PlanVolume {
  const PlanVolume._();

  const factory PlanVolume({
    @Default([]) List<VolumeSession> sessions,

    /// Ordered by muscle group (backend order is preserved).
    @Default({}) Map<String, MuscleVolume> muscles,

    /// Group totals without double counting (only `back` today).
    @Default({}) Map<String, GroupVolume> groups,
    @Default([]) List<VolumeWarning> warnings,
  }) = _PlanVolume;

  factory PlanVolume.fromJson(Map<String, dynamic> json) =>
      _$PlanVolumeFromJson(json);

  bool get isEmpty =>
      sessions.isEmpty ||
      muscles.values.every((muscle) => muscle.weeklySets == 0);

  int countWithStatus(VolumeStatus status) =>
      muscles.values.where((muscle) => muscle.status == status).length;

  /// Muscles grouped by `group`, keeping backend order inside each group.
  Map<String, List<MapEntry<String, MuscleVolume>>> get byGroup {
    final groups = <String, List<MapEntry<String, MuscleVolume>>>{};
    for (final entry in muscles.entries) {
      groups.putIfAbsent(entry.value.group, () => []).add(entry);
    }
    return groups;
  }
}
