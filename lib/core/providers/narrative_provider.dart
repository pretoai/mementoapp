import 'dart:io';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/media_item.dart';
import '../models/media_timeline.dart';
import '../models/story_narrative.dart';
import '../models/photo_item.dart';
import '../models/video_item.dart';
import '../models/media_metadata.dart';
import '../models/media_analysis.dart';
import '../services/timeline_generator_service.dart';

part 'narrative_provider.g.dart';

@riverpod
class NarrativeGenerator extends _$NarrativeGenerator {
  final _timelineGenerator = TimelineGeneratorService();

  @override
  Future<void> build() async {}

  Future<List<MediaItem>> analyzeMedia(List<String> filePaths) async {
    final mediaItems = <MediaItem>[];

    for (final path in filePaths) {
      if (_isVideoFile(path)) {
        // Handle video files
        final videoItem = await _analyzeVideo(path);
        mediaItems.add(videoItem);
      } else {
        // Handle photo files
        final photoItem = await _analyzePhoto(path);
        mediaItems.add(photoItem);
      }
    }

    return mediaItems;
  }

  Future<VideoItem> _analyzeVideo(String path) async {
    // TODO: Implement video analysis
    return VideoItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      path: path,
      timestamp: DateTime.now(),
      metadata: MediaMetadata(
        dateTaken: DateTime.now(),
        width: 1920,
        height: 1080,
        mimeType: 'video/mp4',
        fileSize: 0,
      ),
      analysis: MediaAnalysis(
        objects: [],
        faces: [],
        sceneType: 'unknown',
        dominantMood: 'neutral',
        actionLevel: 0.0,
        compositionScore: 0.0,
        exposureScore: 0.0,
        sharpnessScore: 0.0,
        lightingCondition: 'unknown',
        isSignificantMoment: false,
        tags: [],
      ),
      duration: const Duration(seconds: 0),
      frameRate: 30.0,
      resolution: '1920x1080',
      codec: 'h264',
      bitrate: 0,
      hasAudio: false,
    );
  }

  Future<PhotoItem> _analyzePhoto(String path) async {
    // TODO: Implement photo analysis
    return PhotoItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      path: path,
      timestamp: DateTime.now(),
      metadata: MediaMetadata(
        dateTaken: DateTime.now(),
        width: 1920,
        height: 1080,
        mimeType: 'image/jpeg',
        fileSize: 0,
      ),
      analysis: MediaAnalysis(
        objects: [],
        faces: [],
        sceneType: 'unknown',
        dominantMood: 'neutral',
        actionLevel: 0.0,
        compositionScore: 0.0,
        exposureScore: 0.0,
        sharpnessScore: 0.0,
        lightingCondition: 'unknown',
        isSignificantMoment: false,
        tags: [],
      ),
    );
  }

  Future<MediaTimeline> generateTimeline(List<MediaItem> items) async {
    return _timelineGenerator.generateTimeline(items);
  }

  Future<StoryNarrative> generateNarrative(MediaTimeline timeline) async {
    // Generate initial narrative structure
    final narrative = StoryNarrative(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: 'A Journey to Remember',
      summary: _generateSummary(timeline),
      chapters: await _generateChapters(timeline),
      metadata: timeline.metadata,
      style: NarrativeStyle.chronological,
      coverDescription: _generateCoverDescription(timeline),
      highlights: _generateHighlights(timeline),
      themes: _identifyThemes(timeline),
    );

    return narrative;
  }

  String _generateSummary(MediaTimeline timeline) {
    final photoCount = timeline.metadata['totalPhotos'] as int;
    final videoCount = timeline.metadata['totalVideos'] as int;
    final locationCount = timeline.metadata['locations'] as int;

    return 'A collection of $photoCount photos and $videoCount videos '
        'captured across $locationCount different locations.';
  }

  Future<List<NarrativeChapter>> _generateChapters(
      MediaTimeline timeline) async {
    return timeline.chapters.map((chapter) {
      return NarrativeChapter(
        id: chapter.id,
        title: chapter.title ?? 'Untitled Chapter',
        content: _generateChapterContent(chapter),
        segments: _generateSegments(chapter),
        metadata: chapter.metadata,
        summary: _generateChapterSummary(chapter),
        highlights: _generateChapterHighlights(chapter),
      );
    }).toList();
  }

  String _generateCoverDescription(MediaTimeline timeline) {
    final startDate = timeline.startDate;
    final endDate = timeline.endDate;
    final duration = endDate.difference(startDate).inDays + 1;

    return 'A $duration-day journey captured through moments in time.';
  }

  List<String> _generateHighlights(MediaTimeline timeline) {
    final highlights = <String>[];

    final photoCount = timeline.metadata['totalPhotos'] as int;
    final videoCount = timeline.metadata['totalVideos'] as int;
    final locationCount = timeline.metadata['locations'] as int;

    highlights.add('$photoCount photos captured');
    if (videoCount > 0) {
      highlights.add('$videoCount videos recorded');
    }
    highlights.add('$locationCount locations visited');

    return highlights;
  }

  List<String> _identifyThemes(MediaTimeline timeline) {
    final allTags = timeline.chapters
        .expand((c) => c.segments)
        .expand((s) => s.items)
        .expand((i) => i.analysis.tags)
        .toList();

    final tagCounts = <String, int>{};
    for (final tag in allTags) {
      tagCounts[tag] = (tagCounts[tag] ?? 0) + 1;
    }

    return tagCounts.entries
        .where((e) => e.value >= 3) // At least 3 occurrences
        .map((e) => e.key)
        .toList();
  }

  String _generateChapterContent(TimelineChapter chapter) {
    final location = chapter.location;
    final itemCount = chapter.segments.expand((s) => s.items).length;

    return 'Exploring ${location ?? "new places"} through $itemCount captured moments.';
  }

  List<NarrativeSegment> _generateSegments(TimelineChapter chapter) {
    return chapter.segments.map((segment) {
      return NarrativeSegment(
        id: segment.id,
        content: _generateSegmentContent(segment),
        focus: _determineFocus(segment),
        mediaReferences: _createMediaReferences(segment),
        metadata: segment.metadata,
        technicalDetails: _generateTechnicalDetails(segment),
        emotionalTone: _inferEmotionalTone(segment),
        weatherContext: _describeWeather(segment),
        culturalContext: _describeCulturalContext(segment),
      );
    }).toList();
  }

  String _generateChapterSummary(TimelineChapter chapter) {
    final location = chapter.location;
    final itemCount = chapter.segments.expand((s) => s.items).length;

    return 'A collection of $itemCount moments ${location != null ? "in $location" : ""}.';
  }

  List<String> _generateChapterHighlights(TimelineChapter chapter) {
    final highlights = <String>[];

    final photoCount = chapter.metadata['photoCount'] as int;
    final videoCount = chapter.metadata['videoCount'] as int;

    highlights.add('$photoCount photos');
    if (videoCount > 0) {
      highlights.add('$videoCount videos');
    }

    return highlights;
  }

  bool _isVideoFile(String path) {
    final extension = path.toLowerCase().split('.').last;
    return ['mp4', 'mov', 'avi', 'wmv', 'm4v'].contains(extension);
  }

  SegmentFocus _determineFocus(TimelineSegment segment) {
    if (segment.items.any((item) => item.analysis.faces.length > 2)) {
      return SegmentFocus.people;
    }

    if (segment.items
        .any((item) => (item.analysis.detectedActions?.isNotEmpty ?? false))) {
      return SegmentFocus.action;
    }

    if (segment.items.any((item) => item.analysis.objects.length > 3)) {
      return SegmentFocus.detail;
    }

    if (segment.items.any((item) => item.analysis.dominantMood != 'neutral')) {
      return SegmentFocus.emotion;
    }

    return SegmentFocus.scene;
  }

  String _generateSegmentContent(TimelineSegment segment) {
    final location = segment.location;
    final itemCount = segment.items.length;

    return 'A sequence of $itemCount moments ${location != null ? "in $location" : ""}.';
  }

  List<MediaReference> _createMediaReferences(TimelineSegment segment) {
    return segment.items.map((item) {
      return MediaReference(
        mediaId: item.id,
        description: _generateMediaDescription(item),
        type: _determineReferenceType(item),
        metadata: item.metadata.additionalData ?? {},
        technicalDescription: _generateTechnicalDescription(item),
        emotionalImpact: _describeEmotionalImpact(item),
      );
    }).toList();
  }

  String _generateTechnicalDetails(TimelineSegment segment) {
    final photoCount = segment.items.whereType<PhotoItem>().length;
    final videoCount = segment.items.whereType<VideoItem>().length;
    return '$photoCount photos and $videoCount videos in this sequence.';
  }

  String _inferEmotionalTone(TimelineSegment segment) {
    return segment.metadata['dominantMood'] as String? ?? 'neutral';
  }

  String _describeWeather(TimelineSegment segment) {
    final weather = segment.items.first.metadata.weatherCondition;
    return weather ?? 'Weather information not available';
  }

  String _describeCulturalContext(TimelineSegment segment) {
    final location = segment.location;
    return location ?? 'Location context not available';
  }

  String _generateMediaDescription(MediaItem item) {
    if (item is PhotoItem) {
      return 'A photo capturing ${item.analysis.objects.length} objects';
    } else if (item is VideoItem) {
      return 'A ${item.duration.inSeconds} second video';
    }
    return 'Media item';
  }

  ReferenceType _determineReferenceType(MediaItem item) {
    if (item.analysis.isSignificantMoment) {
      return ReferenceType.primary;
    }

    final hasHighQuality = item.analysis.compositionScore > 0.8 &&
        item.analysis.exposureScore > 0.8 &&
        item.analysis.sharpnessScore > 0.8;
    if (hasHighQuality) {
      return ReferenceType.supporting;
    }

    if (item is PhotoItem && item.aperture != null) {
      return ReferenceType.technical;
    }

    return ReferenceType.contextual;
  }

  String _generateTechnicalDescription(MediaItem item) {
    if (item is PhotoItem) {
      final parts = <String>[];
      if (item.aperture != null) parts.add('f/${item.aperture}');
      if (item.shutterSpeed != null) parts.add('1/${1 / item.shutterSpeed!}s');
      if (item.iso != null) parts.add('ISO ${item.iso}');
      return parts.isEmpty
          ? 'No technical details available'
          : parts.join(', ');
    } else if (item is VideoItem) {
      return '${item.resolution}, ${item.frameRate}fps, ${item.codec}';
    }
    return 'No technical details available';
  }

  String _describeEmotionalImpact(MediaItem item) {
    final mood = item.analysis.dominantMood;
    final faces = item.analysis.faces;

    if (faces.isNotEmpty) {
      final emotions =
          faces.map((f) => f.emotion).where((e) => e != null).toSet();
      if (emotions.isNotEmpty) {
        return 'Captures $mood mood with ${emotions.join(" and ")} expressions';
      }
    }

    return 'Conveys a $mood atmosphere';
  }
}
