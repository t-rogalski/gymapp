// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'volume_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$planVolumeHash() => r'94fe5fab235a07c3053a18a3fad8191a4a1565ee';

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

/// Weekly volume per muscle for a saved plan. Invalidate after any change
/// to the plan's workouts, exercises, sets or reps.
///
/// Copied from [planVolume].
@ProviderFor(planVolume)
const planVolumeProvider = PlanVolumeFamily();

/// Weekly volume per muscle for a saved plan. Invalidate after any change
/// to the plan's workouts, exercises, sets or reps.
///
/// Copied from [planVolume].
class PlanVolumeFamily extends Family<AsyncValue<PlanVolume>> {
  /// Weekly volume per muscle for a saved plan. Invalidate after any change
  /// to the plan's workouts, exercises, sets or reps.
  ///
  /// Copied from [planVolume].
  const PlanVolumeFamily();

  /// Weekly volume per muscle for a saved plan. Invalidate after any change
  /// to the plan's workouts, exercises, sets or reps.
  ///
  /// Copied from [planVolume].
  PlanVolumeProvider call(int planId) {
    return PlanVolumeProvider(planId);
  }

  @override
  PlanVolumeProvider getProviderOverride(
    covariant PlanVolumeProvider provider,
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
  String? get name => r'planVolumeProvider';
}

/// Weekly volume per muscle for a saved plan. Invalidate after any change
/// to the plan's workouts, exercises, sets or reps.
///
/// Copied from [planVolume].
class PlanVolumeProvider extends AutoDisposeFutureProvider<PlanVolume> {
  /// Weekly volume per muscle for a saved plan. Invalidate after any change
  /// to the plan's workouts, exercises, sets or reps.
  ///
  /// Copied from [planVolume].
  PlanVolumeProvider(int planId)
    : this._internal(
        (ref) => planVolume(ref as PlanVolumeRef, planId),
        from: planVolumeProvider,
        name: r'planVolumeProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$planVolumeHash,
        dependencies: PlanVolumeFamily._dependencies,
        allTransitiveDependencies: PlanVolumeFamily._allTransitiveDependencies,
        planId: planId,
      );

  PlanVolumeProvider._internal(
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
    FutureOr<PlanVolume> Function(PlanVolumeRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: PlanVolumeProvider._internal(
        (ref) => create(ref as PlanVolumeRef),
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
  AutoDisposeFutureProviderElement<PlanVolume> createElement() {
    return _PlanVolumeProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is PlanVolumeProvider && other.planId == planId;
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
mixin PlanVolumeRef on AutoDisposeFutureProviderRef<PlanVolume> {
  /// The parameter `planId` of this provider.
  int get planId;
}

class _PlanVolumeProviderElement
    extends AutoDisposeFutureProviderElement<PlanVolume>
    with PlanVolumeRef {
  _PlanVolumeProviderElement(super.provider);

  @override
  int get planId => (origin as PlanVolumeProvider).planId;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
