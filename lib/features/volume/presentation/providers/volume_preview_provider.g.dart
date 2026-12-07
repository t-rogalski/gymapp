// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'volume_preview_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$volumePreviewHash() => r'007957edeff216d100545299b8179bb21d425092';

/// Live volume of the plan being edited. Call [schedule] on every draft
/// change; requests are debounced and out-of-date responses are dropped.
/// `null` data means "nothing to analyse yet".
///
/// Copied from [VolumePreview].
@ProviderFor(VolumePreview)
final volumePreviewProvider =
    AutoDisposeAsyncNotifierProvider<VolumePreview, PlanVolume?>.internal(
      VolumePreview.new,
      name: r'volumePreviewProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$volumePreviewHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$VolumePreview = AutoDisposeAsyncNotifier<PlanVolume?>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
