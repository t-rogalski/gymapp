// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'training_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$trainingPlansHash() => r'19203de9bac9434dedcc5d0e3eac8808602ae991';

/// See also [trainingPlans].
@ProviderFor(trainingPlans)
final trainingPlansProvider =
    AutoDisposeFutureProvider<List<TrainingPlanModel>>.internal(
      trainingPlans,
      name: r'trainingPlansProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$trainingPlansHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef TrainingPlansRef =
    AutoDisposeFutureProviderRef<List<TrainingPlanModel>>;
String _$exerciseCatalogHash() => r'fac08eefb699d05d41574d19cde9f22a0c564b80';

/// See also [exerciseCatalog].
@ProviderFor(exerciseCatalog)
final exerciseCatalogProvider =
    AutoDisposeFutureProvider<List<ExerciseCatalogModel>>.internal(
      exerciseCatalog,
      name: r'exerciseCatalogProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$exerciseCatalogHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ExerciseCatalogRef =
    AutoDisposeFutureProviderRef<List<ExerciseCatalogModel>>;
String _$planWorkoutsHash() => r'672bdd11ee3c862a902ba1c5f8cb5a695c86f0f4';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [planWorkouts].
@ProviderFor(planWorkouts)
const planWorkoutsProvider = PlanWorkoutsFamily();

/// See also [planWorkouts].
class PlanWorkoutsFamily
    extends Family<AsyncValue<List<TrainingWorkoutModel>>> {
  /// See also [planWorkouts].
  const PlanWorkoutsFamily();

  /// See also [planWorkouts].
  PlanWorkoutsProvider call(int planId) {
    return PlanWorkoutsProvider(planId);
  }

  @override
  PlanWorkoutsProvider getProviderOverride(
    covariant PlanWorkoutsProvider provider,
  ) {
    return call(provider.planId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'planWorkoutsProvider';
}

/// See also [planWorkouts].
class PlanWorkoutsProvider
    extends AutoDisposeFutureProvider<List<TrainingWorkoutModel>> {
  /// See also [planWorkouts].
  PlanWorkoutsProvider(int planId)
    : this._internal(
        (ref) => planWorkouts(ref as PlanWorkoutsRef, planId),
        from: planWorkoutsProvider,
        name: r'planWorkoutsProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$planWorkoutsHash,
        dependencies: PlanWorkoutsFamily._dependencies,
        allTransitiveDependencies:
            PlanWorkoutsFamily._allTransitiveDependencies,
        planId: planId,
      );

  PlanWorkoutsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.planId,
  }) : super.internal();

  final int planId;

  @override
  Override overrideWith(
    FutureOr<List<TrainingWorkoutModel>> Function(PlanWorkoutsRef provider)
    create,
  ) {
    return ProviderOverride(
      origin: this,
      override: PlanWorkoutsProvider._internal(
        (ref) => create(ref as PlanWorkoutsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        planId: planId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<TrainingWorkoutModel>> createElement() {
    return _PlanWorkoutsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is PlanWorkoutsProvider && other.planId == planId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, planId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin PlanWorkoutsRef
    on AutoDisposeFutureProviderRef<List<TrainingWorkoutModel>> {
  /// The parameter `planId` of this provider.
  int get planId;
}

class _PlanWorkoutsProviderElement
    extends AutoDisposeFutureProviderElement<List<TrainingWorkoutModel>>
    with PlanWorkoutsRef {
  _PlanWorkoutsProviderElement(super.provider);

  @override
  int get planId => (origin as PlanWorkoutsProvider).planId;
}

String _$editablePlanWorkoutsHash() =>
    r'ceffe714773b2e7c10a1e2d5a8ac44b9d6a056b0';

/// See also [editablePlanWorkouts].
@ProviderFor(editablePlanWorkouts)
const editablePlanWorkoutsProvider = EditablePlanWorkoutsFamily();

/// See also [editablePlanWorkouts].
class EditablePlanWorkoutsFamily
    extends Family<AsyncValue<List<WorkoutDraft>>> {
  /// See also [editablePlanWorkouts].
  const EditablePlanWorkoutsFamily();

  /// See also [editablePlanWorkouts].
  EditablePlanWorkoutsProvider call(int planId) {
    return EditablePlanWorkoutsProvider(planId);
  }

  @override
  EditablePlanWorkoutsProvider getProviderOverride(
    covariant EditablePlanWorkoutsProvider provider,
  ) {
    return call(provider.planId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'editablePlanWorkoutsProvider';
}

/// See also [editablePlanWorkouts].
class EditablePlanWorkoutsProvider
    extends AutoDisposeFutureProvider<List<WorkoutDraft>> {
  /// See also [editablePlanWorkouts].
  EditablePlanWorkoutsProvider(int planId)
    : this._internal(
        (ref) => editablePlanWorkouts(ref as EditablePlanWorkoutsRef, planId),
        from: editablePlanWorkoutsProvider,
        name: r'editablePlanWorkoutsProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$editablePlanWorkoutsHash,
        dependencies: EditablePlanWorkoutsFamily._dependencies,
        allTransitiveDependencies:
            EditablePlanWorkoutsFamily._allTransitiveDependencies,
        planId: planId,
      );

  EditablePlanWorkoutsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.planId,
  }) : super.internal();

  final int planId;

  @override
  Override overrideWith(
    FutureOr<List<WorkoutDraft>> Function(EditablePlanWorkoutsRef provider)
    create,
  ) {
    return ProviderOverride(
      origin: this,
      override: EditablePlanWorkoutsProvider._internal(
        (ref) => create(ref as EditablePlanWorkoutsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        planId: planId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<WorkoutDraft>> createElement() {
    return _EditablePlanWorkoutsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is EditablePlanWorkoutsProvider && other.planId == planId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, planId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin EditablePlanWorkoutsRef
    on AutoDisposeFutureProviderRef<List<WorkoutDraft>> {
  /// The parameter `planId` of this provider.
  int get planId;
}

class _EditablePlanWorkoutsProviderElement
    extends AutoDisposeFutureProviderElement<List<WorkoutDraft>>
    with EditablePlanWorkoutsRef {
  _EditablePlanWorkoutsProviderElement(super.provider);

  @override
  int get planId => (origin as EditablePlanWorkoutsProvider).planId;
}

String _$workoutExercisesHash() => r'8da578271953005eece049eefc97c864f2a7e928';

/// See also [workoutExercises].
@ProviderFor(workoutExercises)
const workoutExercisesProvider = WorkoutExercisesFamily();

/// See also [workoutExercises].
class WorkoutExercisesFamily
    extends Family<AsyncValue<List<WorkoutExerciseModel>>> {
  /// See also [workoutExercises].
  const WorkoutExercisesFamily();

  /// See also [workoutExercises].
  WorkoutExercisesProvider call(int planId, int workoutId) {
    return WorkoutExercisesProvider(planId, workoutId);
  }

  @override
  WorkoutExercisesProvider getProviderOverride(
    covariant WorkoutExercisesProvider provider,
  ) {
    return call(provider.planId, provider.workoutId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'workoutExercisesProvider';
}

/// See also [workoutExercises].
class WorkoutExercisesProvider
    extends AutoDisposeFutureProvider<List<WorkoutExerciseModel>> {
  /// See also [workoutExercises].
  WorkoutExercisesProvider(int planId, int workoutId)
    : this._internal(
        (ref) =>
            workoutExercises(ref as WorkoutExercisesRef, planId, workoutId),
        from: workoutExercisesProvider,
        name: r'workoutExercisesProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$workoutExercisesHash,
        dependencies: WorkoutExercisesFamily._dependencies,
        allTransitiveDependencies:
            WorkoutExercisesFamily._allTransitiveDependencies,
        planId: planId,
        workoutId: workoutId,
      );

  WorkoutExercisesProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.planId,
    required this.workoutId,
  }) : super.internal();

  final int planId;
  final int workoutId;

  @override
  Override overrideWith(
    FutureOr<List<WorkoutExerciseModel>> Function(WorkoutExercisesRef provider)
    create,
  ) {
    return ProviderOverride(
      origin: this,
      override: WorkoutExercisesProvider._internal(
        (ref) => create(ref as WorkoutExercisesRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        planId: planId,
        workoutId: workoutId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<WorkoutExerciseModel>> createElement() {
    return _WorkoutExercisesProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is WorkoutExercisesProvider &&
        other.planId == planId &&
        other.workoutId == workoutId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, planId.hashCode);
    hash = _SystemHash.combine(hash, workoutId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin WorkoutExercisesRef
    on AutoDisposeFutureProviderRef<List<WorkoutExerciseModel>> {
  /// The parameter `planId` of this provider.
  int get planId;

  /// The parameter `workoutId` of this provider.
  int get workoutId;
}

class _WorkoutExercisesProviderElement
    extends AutoDisposeFutureProviderElement<List<WorkoutExerciseModel>>
    with WorkoutExercisesRef {
  _WorkoutExercisesProviderElement(super.provider);

  @override
  int get planId => (origin as WorkoutExercisesProvider).planId;
  @override
  int get workoutId => (origin as WorkoutExercisesProvider).workoutId;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
