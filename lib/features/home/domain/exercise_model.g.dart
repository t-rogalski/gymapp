// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exercise_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$JointStressImpl _$$JointStressImplFromJson(Map<String, dynamic> json) =>
    _$JointStressImpl(
      shoulder: (json['shoulder'] as num?)?.toInt() ?? 0,
      elbow: (json['elbow'] as num?)?.toInt() ?? 0,
      knee: (json['knee'] as num?)?.toInt() ?? 0,
      lowerBack: (json['lower_back'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$JointStressImplToJson(_$JointStressImpl instance) =>
    <String, dynamic>{
      'shoulder': instance.shoulder,
      'elbow': instance.elbow,
      'knee': instance.knee,
      'lower_back': instance.lowerBack,
    };

_$ExerciseModelImpl _$$ExerciseModelImplFromJson(Map<String, dynamic> json) =>
    _$ExerciseModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      primaryMuscles: (json['primary_muscles'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      secondaryMuscles:
          (json['secondary_muscles'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      movementPattern: $enumDecode(
        _$MovementPatternEnumMap,
        json['movement_pattern'],
      ),
      exerciseRole: $enumDecode(_$ExerciseRoleEnumMap, json['exercise_role']),
      equipment: $enumDecode(_$EquipmentEnumMap, json['equipment']),
      laterality: $enumDecode(_$LateralityEnumMap, json['laterality']),
      fatigueScore: (json['fatigue_score'] as num?)?.toInt() ?? 2,
      recoveryCost: (json['recovery_cost'] as num?)?.toInt() ?? 2,
      axialLoad: (json['axial_load'] as num?)?.toInt() ?? 1,
      stability: (json['stability'] as num?)?.toInt() ?? 2,
      skillRequirement: (json['skill_requirement'] as num?)?.toInt() ?? 2,
      sfr: (json['sfr'] as num?)?.toInt() ?? 3,
      lengthBias: $enumDecode(_$LengthBiasEnumMap, json['length_bias']),
      loadingScheme: $enumDecode(
        _$LoadingSchemeEnumMap,
        json['loading_scheme'],
      ),
      jointStress: JointStress.fromJson(
        json['joint_stress'] as Map<String, dynamic>,
      ),
      sets: (json['sets'] as num?)?.toInt() ?? 3,
      reps: (json['reps'] as num?)?.toInt() ?? 10,
      restSeconds: (json['rest_seconds'] as num?)?.toInt() ?? 90,
      emojiIcon: json['emoji_icon'] as String? ?? '',
    );

Map<String, dynamic> _$$ExerciseModelImplToJson(_$ExerciseModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'primary_muscles': instance.primaryMuscles,
      'secondary_muscles': instance.secondaryMuscles,
      'movement_pattern': _$MovementPatternEnumMap[instance.movementPattern]!,
      'exercise_role': _$ExerciseRoleEnumMap[instance.exerciseRole]!,
      'equipment': _$EquipmentEnumMap[instance.equipment]!,
      'laterality': _$LateralityEnumMap[instance.laterality]!,
      'fatigue_score': instance.fatigueScore,
      'recovery_cost': instance.recoveryCost,
      'axial_load': instance.axialLoad,
      'stability': instance.stability,
      'skill_requirement': instance.skillRequirement,
      'sfr': instance.sfr,
      'length_bias': _$LengthBiasEnumMap[instance.lengthBias]!,
      'loading_scheme': _$LoadingSchemeEnumMap[instance.loadingScheme]!,
      'joint_stress': instance.jointStress,
      'sets': instance.sets,
      'reps': instance.reps,
      'rest_seconds': instance.restSeconds,
      'emoji_icon': instance.emojiIcon,
    };

const _$MovementPatternEnumMap = {
  MovementPattern.squat: 'squat',
  MovementPattern.hinge: 'hinge',
  MovementPattern.horizontalPush: 'horizontalPush',
  MovementPattern.horizontalPull: 'horizontalPull',
  MovementPattern.verticalPush: 'verticalPush',
  MovementPattern.verticalPull: 'verticalPull',
  MovementPattern.core: 'core',
  MovementPattern.carry: 'carry',
  MovementPattern.isolation: 'isolation',
};

const _$ExerciseRoleEnumMap = {
  ExerciseRole.primary: 'primary',
  ExerciseRole.secondary: 'secondary',
  ExerciseRole.accessory: 'accessory',
};

const _$EquipmentEnumMap = {
  Equipment.barbell: 'barbell',
  Equipment.dumbbell: 'dumbbell',
  Equipment.cable: 'cable',
  Equipment.machine: 'machine',
  Equipment.smithMachine: 'smithMachine',
  Equipment.kettlebell: 'kettlebell',
  Equipment.resistanceBand: 'resistanceBand',
  Equipment.pullUpBar: 'pullUpBar',
  Equipment.dipBar: 'dipBar',
  Equipment.trx: 'trx',
  Equipment.bodyweight: 'bodyweight',
};

const _$LateralityEnumMap = {
  Laterality.bilateral: 'bilateral',
  Laterality.unilateral: 'unilateral',
  Laterality.alternating: 'alternating',
};

const _$LengthBiasEnumMap = {
  LengthBias.stretched: 'stretched',
  LengthBias.midRange: 'midRange',
  LengthBias.shortened: 'shortened',
};

const _$LoadingSchemeEnumMap = {
  LoadingScheme.weight: 'weight',
  LoadingScheme.reps: 'reps',
  LoadingScheme.time: 'time',
  LoadingScheme.bandTension: 'bandTension',
};
