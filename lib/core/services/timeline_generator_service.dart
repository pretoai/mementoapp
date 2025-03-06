import 'package:collection/collection.dart';
import 'package:meta/meta.dart';
import '../models/media_item.dart' as mi;
import '../models/media_timeline.dart';
import '../models/photo_item.dart';
import '../models/video_item.dart';
import '../utils/location_utils.dart';

class TimelineGeneratorService {
  static const Duration maxTimeGap = Duration(hours: 12);
  static const double locationThresholdMeters = 500;

  Future<MediaTimeline> generateTimeline(List<mi.MediaItem> items) async {
    if (items.isEmpty) {
      throw Exception('Cannot generate timeline from empty media list');
    }

    // Sort items by date
    final sortedItems = List<mi.MediaItem>.from(items)
      ..sort((a, b) {
        final aDate = _getDateTime(a);
        final bDate = _getDateTime(b);
        return aDate.compareTo(bDate);
      });

    // Group items into chapters based on date gaps
    final chapters = await _createChapters(sortedItems);

    return MediaTimeline(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: _generateTimelineTitle(chapters),
      startDate: _getDateTime(sortedItems.first),
      endDate: _getDateTime(sortedItems.last),
      chapters: chapters,
      metadata: _generateTimelineMetadata(chapters),
    );
  }

  @visibleForTesting
  Future<List<TimelineChapter>> _createChapters(
      List<mi.MediaItem> items) async {
    final chapters = <TimelineChapter>[];
    var currentItems = <mi.MediaItem>[];
    var lastDate = _getDateTime(items.first);

    for (final item in items) {
      final itemDate = _getDateTime(item);
      final gap = itemDate.difference(lastDate);

      if (gap > maxTimeGap && currentItems.isNotEmpty) {
        // Create a new chapter when there's a significant time gap
        chapters.add(await _createChapter(currentItems));
        currentItems = [item];
      } else {
        currentItems.add(item);
      }

      lastDate = itemDate;
    }

    // Add the last chapter
    if (currentItems.isNotEmpty) {
      chapters.add(await _createChapter(currentItems));
    }

    return chapters;
  }

  @visibleForTesting
  Future<TimelineChapter> _createChapter(List<mi.MediaItem> items) async {
    final segments = await _createSegments(items);
    final startDate = _getDateTime(items.first);
    final endDate = _getDateTime(items.last);
    final location = await _inferChapterLocation(items);

    return TimelineChapter(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: await _generateChapterTitle(items, location),
      startDate: startDate,
      endDate: endDate,
      segments: segments,
      metadata: _generateChapterMetadata(items),
      description: await _generateChapterDescription(items, location),
      location: location,
    );
  }

  @visibleForTesting
  Future<List<TimelineSegment>> _createSegments(
      List<mi.MediaItem> items) async {
    final segments = <TimelineSegment>[];
    var currentGroup = <mi.MediaItem>[];
    var lastItem = items.first;

    for (final item in items) {
      if (await _shouldStartNewSegment(lastItem, item, currentGroup)) {
        if (currentGroup.isNotEmpty) {
          segments.add(await _createSegment(currentGroup));
          currentGroup = [item];
        } else {
          currentGroup.add(item);
        }
      } else {
        currentGroup.add(item);
      }

      lastItem = item;
    }

    // Add the last segment
    if (currentGroup.isNotEmpty) {
      segments.add(await _createSegment(currentGroup));
    }

    return segments;
  }

  @visibleForTesting
  Future<TimelineSegment> _createSegment(List<mi.MediaItem> items) async {
    final location = await _inferChapterLocation(items);

    return TimelineSegment(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      startDate: _getDateTime(items.first),
      endDate: _getDateTime(items.last),
      location: location,
      items: items,
      metadata: _generateSegmentMetadata(items),
    );
  }

  @visibleForTesting
  Future<bool> _shouldStartNewSegment(
    mi.MediaItem lastItem,
    mi.MediaItem currentItem,
    List<mi.MediaItem> currentGroup,
  ) async {
    // Check time gap
    final timeGap =
        _getDateTime(currentItem).difference(_getDateTime(lastItem));
    if (timeGap > const Duration(minutes: 30)) {
      return true;
    }

    // Check location change
    final lastLocation = _getLocation(lastItem);
    final currentLocation = _getLocation(currentItem);
    if (lastLocation != null && currentLocation != null) {
      final lastLat = lastLocation['latitude'];
      final lastLong = lastLocation['longitude'];
      final currentLat = currentLocation['latitude'];
      final currentLong = currentLocation['longitude'];

      if (lastLat != null &&
          lastLong != null &&
          currentLat != null &&
          currentLong != null) {
        final distance = LocationUtils.calculateDistance(
          lastLat,
          lastLong,
          currentLat,
          currentLong,
        );
        if (distance > locationThresholdMeters) {
          return true;
        }
      }
    }

    // Check content similarity
    if (currentGroup.length >= 2) {
      final similarity = await _calculateContentSimilarity(
        currentGroup.last,
        currentItem,
      );
      if (similarity < 0.5) {
        return true;
      }
    }

    return false;
  }

  DateTime _getDateTime(mi.MediaItem item) {
    return item.timestamp;
  }

  Map<String, double>? _getLocation(mi.MediaItem item) {
    if (item.metadata.latitude != null && item.metadata.longitude != null) {
      return {
        'latitude': item.metadata.latitude!,
        'longitude': item.metadata.longitude!,
      };
    }
    return null;
  }

  Future<String?> _inferChapterLocation(List<mi.MediaItem> items) async {
    // Get the most common location name from items
    final locations = items
        .map((item) => item.metadata.locationName)
        .where((loc) => loc != null)
        .toList();

    if (locations.isEmpty) return null;

    // Return the most frequent location
    return groupBy(locations, (loc) => loc)
        .entries
        .reduce((a, b) => a.value.length > b.value.length ? a : b)
        .key;
  }

  Future<String> _generateChapterTitle(
    List<mi.MediaItem> items,
    String? location,
  ) async {
    final date = _getDateTime(items.first);
    final dateStr =
        '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

    if (location != null) {
      return 'Adventures in $location - $dateStr';
    } else {
      return 'Chapter - $dateStr';
    }
  }

  String _generateTimelineTitle(List<TimelineChapter> chapters) {
    final startDate = chapters.first.startDate;
    final endDate = chapters.last.endDate;
    final duration = endDate.difference(startDate);

    if (duration.inDays <= 1) {
      return 'A Day to Remember - ${_formatDate(startDate)}';
    } else {
      return '${duration.inDays} Days of Adventure - ${_formatDate(startDate)}';
    }
  }

  String _formatDate(DateTime date) {
    final months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  Map<String, dynamic> _generateTimelineMetadata(
      List<TimelineChapter> chapters) {
    return {
      'totalPhotos': chapters
          .expand((c) => c.segments)
          .expand((s) => s.items)
          .whereType<PhotoItem>()
          .length,
      'totalVideos': chapters
          .expand((c) => c.segments)
          .expand((s) => s.items)
          .whereType<VideoItem>()
          .length,
      'locations': chapters
          .map((c) => c.location)
          .where((l) => l != null)
          .toSet()
          .length,
    };
  }

  Map<String, dynamic> _generateChapterMetadata(List<mi.MediaItem> items) {
    return {
      'photoCount': items.whereType<PhotoItem>().length,
      'videoCount': items.whereType<VideoItem>().length,
      'uniqueObjects': items
          .expand((item) => item.analysis.objects)
          .map((obj) => obj.label)
          .toSet()
          .length,
    };
  }

  Map<String, dynamic> _generateSegmentMetadata(List<mi.MediaItem> items) {
    return {
      'itemCount': items.length,
      'hasPhotos': items.whereType<PhotoItem>().isNotEmpty,
      'hasVideos': items.whereType<VideoItem>().isNotEmpty,
      'dominantMood': _findDominantMood(items),
    };
  }

  String _findDominantMood(List<mi.MediaItem> items) {
    final moods = items.map((item) => item.analysis.dominantMood).toList();
    return groupBy(moods, (mood) => mood)
        .entries
        .reduce((a, b) => a.value.length > b.value.length ? a : b)
        .key;
  }

  Future<String> _generateChapterDescription(
    List<mi.MediaItem> items,
    String? location,
  ) async {
    final date = _getDateTime(items.first);
    final timeOfDay = _getTimeOfDay(date);
    final weather = items.first.metadata.weatherCondition;

    var description = 'A $timeOfDay ';
    if (weather != null) {
      description += 'with $weather weather ';
    }
    if (location != null) {
      description += 'in $location ';
    }
    description += 'captured through ${items.length} moments.';

    return description;
  }

  String _getTimeOfDay(DateTime time) {
    final hour = time.hour;
    if (hour >= 5 && hour < 12) return 'Morning';
    if (hour >= 12 && hour < 17) return 'Afternoon';
    if (hour >= 17 && hour < 20) return 'Evening';
    return 'Night';
  }

  Future<double> _calculateContentSimilarity(
    mi.MediaItem item1,
    mi.MediaItem item2,
  ) async {
    // Calculate Jaccard similarity of tags
    final tags1 = item1.analysis.tags.toSet();
    final tags2 = item2.analysis.tags.toSet();

    final intersection = tags1.intersection(tags2).length;
    final union = tags1.union(tags2).length;

    return union == 0 ? 0 : intersection / union;
  }
}
