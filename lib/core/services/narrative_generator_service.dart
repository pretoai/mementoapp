import '../models/media_item.dart';
import '../models/media_timeline.dart';
import '../models/story_narrative.dart';
import '../models/photo_item.dart';
import '../models/video_item.dart';

class NarrativeGeneratorService {
  Future<StoryNarrative> generateNarrative(
    MediaTimeline timeline,
    NarrativeStyle style,
  ) async {
    final chapters = await _generateChapters(timeline.chapters);

    return StoryNarrative(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: _generateTitle(timeline),
      summary: await _generateSummary(timeline),
      chapters: chapters,
      metadata: _generateMetadata(timeline),
      style: style,
      coverDescription: await _generateCoverDescription(timeline),
      highlights: await _generateHighlights(timeline),
      themes: _identifyThemes(timeline),
    );
  }

  Future<List<NarrativeChapter>> _generateChapters(
    List<TimelineChapter> timelineChapters,
  ) async {
    final narrativeChapters = <NarrativeChapter>[];

    for (final chapter in timelineChapters) {
      final segments = await _generateSegments(chapter.segments);
      final content = await _generateChapterContent(chapter, segments);

      narrativeChapters.add(NarrativeChapter(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: _generateChapterTitle(chapter),
        content: content,
        segments: segments,
        metadata: chapter.metadata,
        summary: await _generateChapterSummary(chapter),
        highlights: await _generateChapterHighlights(chapter),
      ));
    }

    return narrativeChapters;
  }

  Future<List<NarrativeSegment>> _generateSegments(
    List<TimelineSegment> timelineSegments,
  ) async {
    final narrativeSegments = <NarrativeSegment>[];

    for (final segment in timelineSegments) {
      final focus = _determineFocus(segment);
      final content = await _generateSegmentContent(segment, focus);
      final mediaRefs = await _createMediaReferences(segment);

      narrativeSegments.add(NarrativeSegment(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        content: content,
        focus: focus,
        mediaReferences: mediaRefs,
        metadata: segment.metadata,
        technicalDetails: _generateTechnicalDetails(segment),
        emotionalTone: _inferEmotionalTone(segment),
        weatherContext: _describeWeather(segment),
        culturalContext: await _describeCulturalContext(segment),
      ));
    }

    return narrativeSegments;
  }

  String _generateTitle(MediaTimeline timeline) {
    final startDate = timeline.startDate;
    final endDate = timeline.endDate;
    final duration = endDate.difference(startDate);
    final locations = timeline.chapters
        .map((c) => c.location)
        .where((l) => l != null)
        .toSet();

    if (locations.length == 1) {
      return 'Adventures in ${locations.first} - ${_formatDate(startDate)}';
    } else if (duration.inDays <= 1) {
      return 'A Day to Remember - ${_formatDate(startDate)}';
    } else {
      return '${duration.inDays} Days of Adventure - ${_formatDate(startDate)}';
    }
  }

  Future<String> _generateSummary(MediaTimeline timeline) async {
    final locations = timeline.chapters
        .map((c) => c.location)
        .where((l) => l != null)
        .toSet();
    final duration = timeline.endDate.difference(timeline.startDate);
    final totalPhotos = timeline.metadata['totalPhotos'] as int;
    final totalVideos = timeline.metadata['totalVideos'] as int;

    var summary = 'A ${duration.inDays}-day journey ';
    if (locations.isNotEmpty) {
      summary += 'through ${locations.join(', ')} ';
    }
    summary += 'captured in $totalPhotos photos';
    if (totalVideos > 0) {
      summary += ' and $totalVideos videos';
    }
    summary += '.';

    return summary;
  }

  Map<String, dynamic> _generateMetadata(MediaTimeline timeline) {
    return {
      ...timeline.metadata,
      'generatedAt': DateTime.now().toIso8601String(),
      'uniqueLocations': timeline.chapters
          .map((c) => c.location)
          .where((l) => l != null)
          .toSet()
          .length,
    };
  }

  Future<String> _generateCoverDescription(MediaTimeline timeline) async {
    final firstChapter = timeline.chapters.first;
    final location = firstChapter.location;
    final date = _formatDate(firstChapter.startDate);
    final weather = firstChapter.segments.first.items.first.metadata.weatherCondition;

    var description = 'The journey begins ';
    if (location != null) {
      description += 'in $location ';
    }
    description += 'on $date';
    if (weather != null) {
      description += ' with $weather weather';
    }
    description += '.';

    return description;
  }

  Future<List<String>> _generateHighlights(MediaTimeline timeline) async {
    final highlights = <String>{};

    // Add location highlights
    final locations = timeline.chapters
        .map((c) => c.location)
        .where((l) => l != null)
        .toSet();
    if (locations.isNotEmpty) {
      highlights.add('Visited ${locations.length} unique locations');
    }

    // Add activity highlights
    final activities = timeline.chapters
        .expand((c) => c.segments)
        .expand((s) => s.items)
        .expand((i) => i.analysis.detectedActions ?? [])
        .toSet();
    if (activities.isNotEmpty) {
      highlights.add('Enjoyed activities like ${activities.join(', ')}');
    }

    // Add people highlights
    final totalFaces = timeline.chapters
        .expand((c) => c.segments)
        .expand((s) => s.items)
        .map((i) => i.analysis.faces.length)
        .fold(0, (a, b) => a + b);
    if (totalFaces > 0) {
      highlights.add('Shared moments with $totalFaces people');
    }

    return highlights.toList();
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

  String _generateChapterTitle(TimelineChapter chapter) {
    final date = _formatDate(chapter.startDate);
    if (chapter.location != null) {
      return 'Adventures in ${chapter.location} - $date';
    } else {
      return 'Chapter - $date';
    }
  }

  Future<String> _generateChapterContent(
    TimelineChapter chapter,
    List<NarrativeSegment> segments,
  ) async {
    final location = chapter.location;
    final date = _formatDate(chapter.startDate);
    final timeOfDay = _getTimeOfDay(chapter.startDate);
    
    var content = 'Our journey continues on a $timeOfDay in $date';
    if (location != null) {
      content += ' as we explore $location';
    }
    content += '. ';

    // Add segment narratives
    content += segments.map((s) => s.content).join(' ');

    return content;
  }

  Future<String> _generateChapterSummary(TimelineChapter chapter) async {
    final items = chapter.segments.expand((s) => s.items).toList();
    final location = chapter.location;
    final activities = items
        .expand((i) => i.analysis.detectedActions ?? [])
        .toSet();
    final mood = items
        .map((i) => i.analysis.dominantMood)
        .fold<String>('neutral', (a, b) => b);

    var summary = 'A $mood day ';
    if (location != null) {
      summary += 'in $location ';
    }
    if (activities.isNotEmpty) {
      summary += 'filled with ${activities.join(', ')} ';
    }
    summary += 'captured through ${items.length} moments.';

    return summary;
  }

  Future<List<String>> _generateChapterHighlights(
    TimelineChapter chapter,
  ) async {
    final highlights = <String>[];
    final items = chapter.segments.expand((s) => s.items).toList();

    // Add photo highlight
    final photoCount = items.where((i) => i is PhotoItem).length;
    if (photoCount > 0) {
      highlights.add('$photoCount photos captured');
    }

    // Add video highlight
    final videoCount = items.where((i) => i is VideoItem).length;
    if (videoCount > 0) {
      highlights.add('$videoCount videos recorded');
    }

    // Add significant moments
    final significantCount = items
        .where((i) => i.analysis.isSignificantMoment)
        .length;
    if (significantCount > 0) {
      highlights.add('$significantCount significant moments');
    }

    return highlights;
  }

  SegmentFocus _determineFocus(TimelineSegment segment) {
    final items = segment.items;
    final hasMany = items.any((item) =>
        item.analysis.objects.where((obj) => obj.label == 'person').length > 2);
    
    if (hasMany) {
      return SegmentFocus.people;
    }

    final hasAction = items.any((item) =>
        (item.analysis.detectedActions?.isNotEmpty ?? false) ||
        item.analysis.actionLevel > 0.7);
    
    if (hasAction) {
      return SegmentFocus.action;
    }

    final hasDetails = items.any((item) =>
        item.analysis.objects.length > 3);
    
    if (hasDetails) {
      return SegmentFocus.detail;
    }

    final hasEmotion = items.any((item) =>
        item.analysis.dominantMood != 'neutral');
    
    if (hasEmotion) {
      return SegmentFocus.emotion;
    }

    return SegmentFocus.scene;
  }

  Future<String> _generateSegmentContent(
    TimelineSegment segment,
    SegmentFocus focus,
  ) async {
    switch (focus) {
      case SegmentFocus.scene:
        return _generateSceneDescription(segment);
      case SegmentFocus.action:
        return _generateActionDescription(segment);
      case SegmentFocus.people:
        return _generatePeopleDescription(segment);
      case SegmentFocus.detail:
        return _generateDetailDescription(segment);
      case SegmentFocus.emotion:
        return _generateEmotionalDescription(segment);
    }
  }

  String _generateSceneDescription(TimelineSegment segment) {
    final items = segment.items;
    final location = segment.location;
    final sceneTypes = items
        .map((i) => i.analysis.sceneType)
        .toSet();
    final commonObjects = items
        .expand((i) => i.analysis.objects)
        .map((obj) => obj.label)
        .toSet()
        .take(3)
        .toList();

    var description = 'The scene unfolds ';
    if (location != null) {
      description += 'in $location, ';
    }
    description += 'where we find ourselves in a ${sceneTypes.join('/')} setting ';
    if (commonObjects.isNotEmpty) {
      description += 'surrounded by ${commonObjects.join(', ')}';
    }
    description += '.';

    return description;
  }

  String _generateActionDescription(TimelineSegment segment) {
    final items = segment.items;
    final actions = items
        .expand((i) => i.analysis.detectedActions ?? [])
        .toSet();
    final avgActionLevel = items
        .map((i) => i.analysis.actionLevel)
        .fold(0.0, (a, b) => a + b) / items.length;

    var description = '';
    if (actions.isNotEmpty) {
      description += 'We ${actions.join(' and ')} ';
    } else if (avgActionLevel > 0.7) {
      description += 'The scene is filled with intense activity ';
    } else if (avgActionLevel > 0.3) {
      description += 'There is moderate movement and action ';
    } else {
      description += 'The moment is calm and peaceful ';
    }
    description += '.';

    return description;
  }

  String _generatePeopleDescription(TimelineSegment segment) {
    final items = segment.items;
    final totalFaces = items
        .expand((i) => i.analysis.faces)
        .length;
    final hasSmiles = items
        .expand((i) => i.analysis.faces)
        .any((f) => f.isSmiling ?? false);
    final emotions = items
        .expand((i) => i.analysis.faces)
        .map((f) => f.emotion)
        .where((e) => e != null)
        .toSet();

    var description = 'The moment is shared with $totalFaces people';
    if (hasSmiles) {
      description += ', with smiles all around';
    }
    if (emotions.isNotEmpty) {
      description += ', expressing ${emotions.join(' and ')}';
    }
    description += '.';

    return description;
  }

  String _generateDetailDescription(TimelineSegment segment) {
    final items = segment.items;
    final objects = items
        .expand((i) => i.analysis.objects)
        .where((obj) => obj.confidence > 0.7)
        .map((obj) => obj.label)
        .toSet()
        .take(5)
        .toList();

    var description = 'Looking closer, we notice ';
    if (objects.isNotEmpty) {
      description += objects.join(', ');
    } else {
      description += 'various interesting details';
    }
    description += '.';

    return description;
  }

  String _generateEmotionalDescription(TimelineSegment segment) {
    final items = segment.items;
    final mood = items
        .map((i) => i.analysis.dominantMood)
        .fold<String>('neutral', (a, b) => b);
    final weather = items.first.metadata.weatherCondition;

    var description = 'The atmosphere is $mood';
    if (weather != null) {
      description += ', complemented by the $weather weather';
    }
    description += '.';

    return description;
  }

  Future<List<MediaReference>> _createMediaReferences(
    TimelineSegment segment,
  ) async {
    final references = <MediaReference>[];

    for (final item in segment.items) {
      references.add(MediaReference(
        mediaId: item.id,
        description: _generateMediaDescription(item),
        type: _determineReferenceType(item),
        metadata: item.metadata.additionalData ?? {},
        technicalDescription: _generateTechnicalDescription(item),
        emotionalImpact: _describeEmotionalImpact(item),
      ));
    }

    return references;
  }

  String _generateMediaDescription(MediaItem item) {
    if (item is PhotoItem) {
      return _generatePhotoDescription(item);
    } else if (item is VideoItem) {
      return _generateVideoDescription(item as VideoItem);
    }
    return '';
  }

  String _generatePhotoDescription(PhotoItem item) {
    final objects = item.analysis.objects
        .where((obj) => obj.confidence > 0.7)
        .map((obj) => obj.label)
        .take(3)
        .toList();
    final faces = item.analysis.faces.length;

    var description = '';
    if (faces > 0) {
      description += 'A photo capturing $faces ${faces == 1 ? 'person' : 'people'}';
      if (objects.isNotEmpty) {
        description += ' with ${objects.join(', ')}';
      }
    } else if (objects.isNotEmpty) {
      description += 'A photo showing ${objects.join(', ')}';
    } else {
      description += 'A scenic photo';
    }
    description += '.';

    return description;
  }

  String _generateVideoDescription(VideoItem item) {
    final duration = item.duration;
    final actions = item.analysis.detectedActions ?? [];
    final audioTypes = item.audioTypes ?? [];

    var description = 'A ${duration.inSeconds}-second video';
    if (actions.isNotEmpty) {
      description += ' capturing ${actions.join(' and ')}';
    }
    if (audioTypes.isNotEmpty) {
      description += ' with ${audioTypes.join(' and ')}';
    }
    description += '.';

    return description;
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

    final hasTechnicalInterest = item is PhotoItem &&
                                item.aperture != null &&
                                item.shutterSpeed != null &&
                                item.iso != null;
    if (hasTechnicalInterest) {
      return ReferenceType.technical;
    }

    return ReferenceType.contextual;
  }

  String _generateTechnicalDescription(MediaItem item) {
    if (item is! PhotoItem) return '';

    final aperture = item.aperture;
    final shutterSpeed = item.shutterSpeed;
    final iso = item.iso;
    final focalLength = item.focalLength;

    var description = 'Shot';
    if (focalLength != null) {
      description += ' at ${focalLength}mm';
    }
    if (aperture != null) {
      description += ' f/$aperture';
    }
    if (shutterSpeed != null) {
      description += ' 1/${(1/shutterSpeed).round()}s';
    }
    if (iso != null) {
      description += ' ISO$iso';
    }
    description += '.';

    return description;
  }

  String _describeEmotionalImpact(MediaItem item) {
    final mood = item.analysis.dominantMood;
    final actionLevel = item.analysis.actionLevel;
    final faces = item.analysis.faces;

    var impact = 'Creates a $mood atmosphere';
    if (actionLevel > 0.7) {
      impact += ' with high energy';
    } else if (actionLevel < 0.3) {
      impact += ' with calm serenity';
    }
    if (faces.isNotEmpty) {
      final emotions = faces
          .map((f) => f.emotion)
          .where((e) => e != null)
          .toSet();
      if (emotions.isNotEmpty) {
        impact += ', reflecting ${emotions.join(' and ')}';
      }
    }
    impact += '.';

    return impact;
  }

  String _generateTechnicalDetails(TimelineSegment segment) {
    final items = segment.items;
    final photoCount = items.where((i) => i is PhotoItem).length;
    final videoCount = items.where((i) => i is VideoItem).length;
    final totalDuration = items
        .whereType<VideoItem>()
        .fold(Duration.zero, (sum, item) => sum + item.duration);

    var details = '$photoCount photos';
    if (videoCount > 0) {
      details += ' and $videoCount videos spanning ${totalDuration.inSeconds} seconds';
    }
    details += ' capture this moment.';

    return details;
  }

  String _inferEmotionalTone(TimelineSegment segment) {
    final items = segment.items;
    final moods = items.map((i) => i.analysis.dominantMood).toSet();
    final avgActionLevel = items
        .map((i) => i.analysis.actionLevel)
        .fold(0.0, (a, b) => a + b) / items.length;

    if (avgActionLevel > 0.7) {
      return 'high-energy and dynamic';
    } else if (avgActionLevel < 0.3) {
      return 'calm and peaceful';
    } else if (moods.contains('celebratory')) {
      return 'festive and joyous';
    } else if (moods.contains('relaxed')) {
      return 'laid-back and comfortable';
    }

    return 'balanced and natural';
  }

  String _describeWeather(TimelineSegment segment) {
    final weather = segment.items.first.metadata.weatherCondition;
    if (weather == null) return '';

    final timeOfDay = _getTimeOfDay(segment.startDate);
    return 'A $weather $timeOfDay';
  }

  Future<String> _describeCulturalContext(TimelineSegment segment) async {
    final location = segment.location;
    if (location == null) return '';

    // TODO: Implement cultural context lookup based on location
    return 'Local culture and customs add to the experience';
  }

  String _formatDate(DateTime date) {
    final months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  String _getTimeOfDay(DateTime time) {
    final hour = time.hour;
    if (hour >= 5 && hour < 12) return 'morning';
    if (hour >= 12 && hour < 17) return 'afternoon';
    if (hour >= 17 && hour < 20) return 'evening';
    return 'night';
  }
} 