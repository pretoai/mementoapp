import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../repositories/media_repository.dart';
import '../models/media_item.dart';
import '../models/media_timeline.dart';
import '../models/story_narrative.dart';

part 'repository_provider.g.dart';

@riverpod
MediaRepository mediaRepository(MediaRepositoryRef ref) {
  return MediaRepository();
}

@riverpod
class MediaItems extends _$MediaItems {
  @override
  Future<List<MediaItem>> build() async {
    final repository = ref.watch(mediaRepositoryProvider);
    return repository.loadMediaItems();
  }

  Future<void> addItems(List<MediaItem> items) async {
    final repository = ref.read(mediaRepositoryProvider);
    await repository.saveMediaItems(items);
    ref.invalidateSelf();
  }

  Future<void> deleteItem(String id) async {
    final repository = ref.read(mediaRepositoryProvider);
    await repository.deleteMediaItem(id);
    ref.invalidateSelf();
  }
}

@riverpod
class Timelines extends _$Timelines {
  @override
  Future<List<MediaTimeline>> build() async {
    final repository = ref.watch(mediaRepositoryProvider);
    return repository.loadTimelines();
  }

  Future<void> addTimeline(MediaTimeline timeline) async {
    final repository = ref.read(mediaRepositoryProvider);
    await repository.saveTimeline(timeline);
    ref.invalidateSelf();
  }

  Future<void> deleteTimeline(String id) async {
    final repository = ref.read(mediaRepositoryProvider);
    await repository.deleteTimeline(id);
    ref.invalidateSelf();
  }
}

@riverpod
class Narratives extends _$Narratives {
  @override
  Future<List<StoryNarrative>> build() async {
    final repository = ref.watch(mediaRepositoryProvider);
    return repository.loadNarratives();
  }

  Future<void> addNarrative(StoryNarrative narrative) async {
    final repository = ref.read(mediaRepositoryProvider);
    await repository.saveNarrative(narrative);
    ref.invalidateSelf();
  }

  Future<void> deleteNarrative(String id) async {
    final repository = ref.read(mediaRepositoryProvider);
    await repository.deleteNarrative(id);
    ref.invalidateSelf();
  }
} 