import 'package:json_annotation/json_annotation.dart';
part 'story_narrative.g.dart';

enum NarrativeStyle {
  chronological,
  thematic,
  emotional,
  technical,
  cinematic,
}

enum SegmentFocus {
  scene,
  action,
  people,
  detail,
  emotion,
}

enum ReferenceType {
  primary,
  supporting,
  technical,
  contextual,
}

@JsonSerializable()
class StoryNarrative {
  final String id;
  final String title;
  final String summary;
  final List<NarrativeChapter> chapters;
  final Map<String, dynamic> metadata;
  final NarrativeStyle style;
  final String coverDescription;
  final List<String> highlights;
  final List<String> themes;

  StoryNarrative({
    required this.id,
    required this.title,
    required this.summary,
    required this.chapters,
    required this.metadata,
    required this.style,
    required this.coverDescription,
    required this.highlights,
    required this.themes,
  });

  factory StoryNarrative.fromJson(Map<String, dynamic> json) =>
      _$StoryNarrativeFromJson(json);

  Map<String, dynamic> toJson() => _$StoryNarrativeToJson(this);
}

@JsonSerializable()
class NarrativeChapter {
  final String id;
  final String title;
  final String content;
  final List<NarrativeSegment> segments;
  final Map<String, dynamic> metadata;
  final String summary;
  final List<String> highlights;

  NarrativeChapter({
    required this.id,
    required this.title,
    required this.content,
    required this.segments,
    required this.metadata,
    required this.summary,
    required this.highlights,
  });

  factory NarrativeChapter.fromJson(Map<String, dynamic> json) =>
      _$NarrativeChapterFromJson(json);

  Map<String, dynamic> toJson() => _$NarrativeChapterToJson(this);
}

@JsonSerializable()
class NarrativeSegment {
  final String id;
  final String content;
  final SegmentFocus focus;
  final List<MediaReference> mediaReferences;
  final Map<String, dynamic> metadata;
  final String technicalDetails;
  final String emotionalTone;
  final String weatherContext;
  final String culturalContext;

  NarrativeSegment({
    required this.id,
    required this.content,
    required this.focus,
    required this.mediaReferences,
    required this.metadata,
    required this.technicalDetails,
    required this.emotionalTone,
    required this.weatherContext,
    required this.culturalContext,
  });

  factory NarrativeSegment.fromJson(Map<String, dynamic> json) =>
      _$NarrativeSegmentFromJson(json);

  Map<String, dynamic> toJson() => _$NarrativeSegmentToJson(this);
}

@JsonSerializable()
class MediaReference {
  final String mediaId;
  final String description;
  final ReferenceType type;
  final Map<String, dynamic> metadata;
  final String technicalDescription;
  final String emotionalImpact;

  MediaReference({
    required this.mediaId,
    required this.description,
    required this.type,
    required this.metadata,
    required this.technicalDescription,
    required this.emotionalImpact,
  });

  factory MediaReference.fromJson(Map<String, dynamic> json) =>
      _$MediaReferenceFromJson(json);

  Map<String, dynamic> toJson() => _$MediaReferenceToJson(this);
}

extension NarrativeStyleX on NarrativeStyle {
  String get displayName {
    switch (this) {
      case NarrativeStyle.chronological:
        return 'Chronological';
      case NarrativeStyle.thematic:
        return 'Thematic';
      case NarrativeStyle.emotional:
        return 'Emotional';
      case NarrativeStyle.technical:
        return 'Technical';
      case NarrativeStyle.cinematic:
        return 'Cinematic';
    }
  }
}

extension SegmentFocusX on SegmentFocus {
  String get displayName {
    switch (this) {
      case SegmentFocus.scene:
        return 'Scene Description';
      case SegmentFocus.action:
        return 'Action';
      case SegmentFocus.people:
        return 'People';
      case SegmentFocus.detail:
        return 'Detail';
      case SegmentFocus.emotion:
        return 'Emotion';
    }
  }
}

extension ReferenceTypeX on ReferenceType {
  String get displayName {
    switch (this) {
      case ReferenceType.primary:
        return 'Primary';
      case ReferenceType.supporting:
        return 'Supporting';
      case ReferenceType.contextual:
        return 'Context';
      case ReferenceType.technical:
        return 'Technical';
    }
  }
} 