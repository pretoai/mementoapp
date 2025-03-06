// ignore_for_file: constant_identifier_names, avoid_print

import 'dart:io';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import '../models/media_item.dart';
import '../models/media_timeline.dart';
import '../models/story_narrative.dart';

class MediaRepository {
  static const String MEDIA_DIR = 'media';
  static const String TIMELINE_DIR = 'timelines';
  static const String NARRATIVE_DIR = 'narratives';

  Future<String> saveMedia(File mediaFile) async {
    final appDir = await getApplicationDocumentsDirectory();
    final mediaDir = Directory(path.join(appDir.path, MEDIA_DIR));
    await mediaDir.create(recursive: true);

    final fileName = path.basename(mediaFile.path);
    final savedFile = await mediaFile.copy(
      path.join(mediaDir.path, fileName),
    );

    return savedFile.path;
  }

  Future<List<String>> saveMediaBatch(List<File> mediaFiles) async {
    final savedPaths = <String>[];
    for (final file in mediaFiles) {
      try {
        final savedPath = await saveMedia(file);
        savedPaths.add(savedPath);
      } catch (e) {
        print('Error saving media file ${file.path}: $e');
      }
    }
    return savedPaths;
  }

  Future<void> saveMediaItem(MediaItem item) async {
    final appDir = await getApplicationDocumentsDirectory();
    final itemsDir = Directory(path.join(appDir.path, MEDIA_DIR, 'items'));
    await itemsDir.create(recursive: true);

    final file = File(path.join(itemsDir.path, '${item.id}.json'));
    await file.writeAsString(item.toJson().toString());
  }

  Future<void> saveMediaItems(List<MediaItem> items) async {
    for (final item in items) {
      try {
        await saveMediaItem(item);
      } catch (e) {
        print('Error saving media item ${item.id}: $e');
      }
    }
  }

  Future<void> saveTimeline(MediaTimeline timeline) async {
    final appDir = await getApplicationDocumentsDirectory();
    final timelinesDir = Directory(path.join(appDir.path, TIMELINE_DIR));
    await timelinesDir.create(recursive: true);

    final file = File(path.join(timelinesDir.path, '${timeline.id}.json'));
    await file.writeAsString(timeline.toJson().toString());
  }

  Future<void> saveNarrative(StoryNarrative narrative) async {
    final appDir = await getApplicationDocumentsDirectory();
    final narrativesDir = Directory(path.join(appDir.path, NARRATIVE_DIR));
    await narrativesDir.create(recursive: true);

    final file = File(path.join(narrativesDir.path, '${narrative.id}.json'));
    await file.writeAsString(narrative.toJson().toString());
  }

  Future<List<MediaItem>> loadMediaItems() async {
    final appDir = await getApplicationDocumentsDirectory();
    final itemsDir = Directory(path.join(appDir.path, MEDIA_DIR, 'items'));
    
    if (!await itemsDir.exists()) {
      return [];
    }

    final items = <MediaItem>[];
    await for (final file in itemsDir.list()) {
      if (file is File && file.path.endsWith('.json')) {
        try {
          final json = await file.readAsString();
          items.add(MediaItem.fromJson(json as Map<String, dynamic>));
        } catch (e) {
          print('Error loading media item from ${file.path}: $e');
        }
      }
    }

    return items;
  }

  Future<List<MediaTimeline>> loadTimelines() async {
    final appDir = await getApplicationDocumentsDirectory();
    final timelinesDir = Directory(path.join(appDir.path, TIMELINE_DIR));
    
    if (!await timelinesDir.exists()) {
      return [];
    }

    final timelines = <MediaTimeline>[];
    await for (final file in timelinesDir.list()) {
      if (file is File && file.path.endsWith('.json')) {
        try {
          final json = await file.readAsString();
          timelines.add(MediaTimeline.fromJson(json as Map<String, dynamic>));
        } catch (e) {
          print('Error loading timeline from ${file.path}: $e');
        }
      }
    }

    return timelines;
  }

  Future<List<StoryNarrative>> loadNarratives() async {
    final appDir = await getApplicationDocumentsDirectory();
    final narrativesDir = Directory(path.join(appDir.path, NARRATIVE_DIR));
    
    if (!await narrativesDir.exists()) {
      return [];
    }

    final narratives = <StoryNarrative>[];
    await for (final file in narrativesDir.list()) {
      if (file is File && file.path.endsWith('.json')) {
        try {
          final json = await file.readAsString();
          narratives.add(StoryNarrative.fromJson(json as Map<String, dynamic>));
        } catch (e) {
          print('Error loading narrative from ${file.path}: $e');
        }
      }
    }

    return narratives;
  }

  Future<void> deleteMediaItem(String id) async {
    final appDir = await getApplicationDocumentsDirectory();
    final itemFile = File(path.join(appDir.path, MEDIA_DIR, 'items', '$id.json'));
    
    if (await itemFile.exists()) {
      await itemFile.delete();
    }
  }

  Future<void> deleteTimeline(String id) async {
    final appDir = await getApplicationDocumentsDirectory();
    final timelineFile = File(path.join(appDir.path, TIMELINE_DIR, '$id.json'));
    
    if (await timelineFile.exists()) {
      await timelineFile.delete();
    }
  }

  Future<void> deleteNarrative(String id) async {
    final appDir = await getApplicationDocumentsDirectory();
    final narrativeFile = File(path.join(appDir.path, NARRATIVE_DIR, '$id.json'));
    
    if (await narrativeFile.exists()) {
      await narrativeFile.delete();
    }
  }

  Future<void> cleanupUnusedMedia() async {
    final appDir = await getApplicationDocumentsDirectory();
    final mediaDir = Directory(path.join(appDir.path, MEDIA_DIR));
    
    if (!await mediaDir.exists()) {
      return;
    }

    // Get all media items to check which files are still referenced
    final items = await loadMediaItems();
    final referencedPaths = items.map((item) => item.path).toSet();

    // Delete unreferenced media files
    await for (final file in mediaDir.list(recursive: true)) {
      if (file is File && !file.path.endsWith('.json')) {
        if (!referencedPaths.contains(file.path)) {
          try {
            await file.delete();
          } catch (e) {
            print('Error deleting unused media file ${file.path}: $e');
          }
        }
      }
    }
  }
} 