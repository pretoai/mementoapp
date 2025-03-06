// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'story_narrative.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoryNarrative _$StoryNarrativeFromJson(Map<String, dynamic> json) =>
    StoryNarrative(
      id: json['id'] as String,
      title: json['title'] as String,
      summary: json['summary'] as String,
      chapters: (json['chapters'] as List<dynamic>)
          .map((e) => NarrativeChapter.fromJson(e as Map<String, dynamic>))
          .toList(),
      metadata: json['metadata'] as Map<String, dynamic>,
      style: $enumDecode(_$NarrativeStyleEnumMap, json['style']),
      coverDescription: json['coverDescription'] as String,
      highlights: (json['highlights'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      themes:
          (json['themes'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$StoryNarrativeToJson(StoryNarrative instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'summary': instance.summary,
      'chapters': instance.chapters,
      'metadata': instance.metadata,
      'style': _$NarrativeStyleEnumMap[instance.style]!,
      'coverDescription': instance.coverDescription,
      'highlights': instance.highlights,
      'themes': instance.themes,
    };

const _$NarrativeStyleEnumMap = {
  NarrativeStyle.chronological: 'chronological',
  NarrativeStyle.thematic: 'thematic',
  NarrativeStyle.emotional: 'emotional',
  NarrativeStyle.technical: 'technical',
  NarrativeStyle.cinematic: 'cinematic',
};

NarrativeChapter _$NarrativeChapterFromJson(Map<String, dynamic> json) =>
    NarrativeChapter(
      id: json['id'] as String,
      title: json['title'] as String,
      content: json['content'] as String,
      segments: (json['segments'] as List<dynamic>)
          .map((e) => NarrativeSegment.fromJson(e as Map<String, dynamic>))
          .toList(),
      metadata: json['metadata'] as Map<String, dynamic>,
      summary: json['summary'] as String,
      highlights: (json['highlights'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$NarrativeChapterToJson(NarrativeChapter instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'content': instance.content,
      'segments': instance.segments,
      'metadata': instance.metadata,
      'summary': instance.summary,
      'highlights': instance.highlights,
    };

NarrativeSegment _$NarrativeSegmentFromJson(Map<String, dynamic> json) =>
    NarrativeSegment(
      id: json['id'] as String,
      content: json['content'] as String,
      focus: $enumDecode(_$SegmentFocusEnumMap, json['focus']),
      mediaReferences: (json['mediaReferences'] as List<dynamic>)
          .map((e) => MediaReference.fromJson(e as Map<String, dynamic>))
          .toList(),
      metadata: json['metadata'] as Map<String, dynamic>,
      technicalDetails: json['technicalDetails'] as String,
      emotionalTone: json['emotionalTone'] as String,
      weatherContext: json['weatherContext'] as String,
      culturalContext: json['culturalContext'] as String,
    );

Map<String, dynamic> _$NarrativeSegmentToJson(NarrativeSegment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'content': instance.content,
      'focus': _$SegmentFocusEnumMap[instance.focus]!,
      'mediaReferences': instance.mediaReferences,
      'metadata': instance.metadata,
      'technicalDetails': instance.technicalDetails,
      'emotionalTone': instance.emotionalTone,
      'weatherContext': instance.weatherContext,
      'culturalContext': instance.culturalContext,
    };

const _$SegmentFocusEnumMap = {
  SegmentFocus.scene: 'scene',
  SegmentFocus.action: 'action',
  SegmentFocus.people: 'people',
  SegmentFocus.detail: 'detail',
  SegmentFocus.emotion: 'emotion',
};

MediaReference _$MediaReferenceFromJson(Map<String, dynamic> json) =>
    MediaReference(
      mediaId: json['mediaId'] as String,
      description: json['description'] as String,
      type: $enumDecode(_$ReferenceTypeEnumMap, json['type']),
      metadata: json['metadata'] as Map<String, dynamic>,
      technicalDescription: json['technicalDescription'] as String,
      emotionalImpact: json['emotionalImpact'] as String,
    );

Map<String, dynamic> _$MediaReferenceToJson(MediaReference instance) =>
    <String, dynamic>{
      'mediaId': instance.mediaId,
      'description': instance.description,
      'type': _$ReferenceTypeEnumMap[instance.type]!,
      'metadata': instance.metadata,
      'technicalDescription': instance.technicalDescription,
      'emotionalImpact': instance.emotionalImpact,
    };

const _$ReferenceTypeEnumMap = {
  ReferenceType.primary: 'primary',
  ReferenceType.supporting: 'supporting',
  ReferenceType.technical: 'technical',
  ReferenceType.contextual: 'contextual',
};
