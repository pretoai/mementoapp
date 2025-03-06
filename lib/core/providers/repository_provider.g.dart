// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$mediaRepositoryHash() => r'af880f0bdfd6cecf5141035446960ec07315f0f3';

/// See also [mediaRepository].
@ProviderFor(mediaRepository)
final mediaRepositoryProvider = AutoDisposeProvider<MediaRepository>.internal(
  mediaRepository,
  name: r'mediaRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$mediaRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MediaRepositoryRef = AutoDisposeProviderRef<MediaRepository>;
String _$mediaItemsHash() => r'41dad30bcd0ca02323de36fa3c66ac09da324a68';

/// See also [MediaItems].
@ProviderFor(MediaItems)
final mediaItemsProvider =
    AutoDisposeAsyncNotifierProvider<MediaItems, List<MediaItem>>.internal(
  MediaItems.new,
  name: r'mediaItemsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$mediaItemsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$MediaItems = AutoDisposeAsyncNotifier<List<MediaItem>>;
String _$timelinesHash() => r'76161b41532a9a88c4649b1c6812de8d3ae9ec08';

/// See also [Timelines].
@ProviderFor(Timelines)
final timelinesProvider =
    AutoDisposeAsyncNotifierProvider<Timelines, List<MediaTimeline>>.internal(
  Timelines.new,
  name: r'timelinesProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$timelinesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$Timelines = AutoDisposeAsyncNotifier<List<MediaTimeline>>;
String _$narrativesHash() => r'c41f60de5231db7596fa48f1bd00e5cc7dc1afa8';

/// See also [Narratives].
@ProviderFor(Narratives)
final narrativesProvider =
    AutoDisposeAsyncNotifierProvider<Narratives, List<StoryNarrative>>.internal(
  Narratives.new,
  name: r'narrativesProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$narrativesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$Narratives = AutoDisposeAsyncNotifier<List<StoryNarrative>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
