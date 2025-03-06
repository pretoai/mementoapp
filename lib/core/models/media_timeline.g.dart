// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_timeline.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MediaTimeline _$MediaTimelineFromJson(Map<String, dynamic> json) =>
    MediaTimeline(
      id: json['id'] as String,
      title: json['title'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      chapters: (json['chapters'] as List<dynamic>)
          .map((e) => TimelineChapter.fromJson(e as Map<String, dynamic>))
          .toList(),
      metadata: json['metadata'] as Map<String, dynamic>,
      description: json['description'] as String?,
      coverImagePath: json['coverImagePath'] as String?,
    );

Map<String, dynamic> _$MediaTimelineToJson(MediaTimeline instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'startDate': instance.startDate.toIso8601String(),
      'endDate': instance.endDate.toIso8601String(),
      'chapters': instance.chapters,
      'metadata': instance.metadata,
      'description': instance.description,
      'coverImagePath': instance.coverImagePath,
    };

TimelineChapter _$TimelineChapterFromJson(Map<String, dynamic> json) =>
    TimelineChapter(
      id: json['id'] as String,
      title: json['title'] as String?,
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      location: json['location'] as String?,
      segments: (json['segments'] as List<dynamic>)
          .map((e) => TimelineSegment.fromJson(e as Map<String, dynamic>))
          .toList(),
      metadata: json['metadata'] as Map<String, dynamic>,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$TimelineChapterToJson(TimelineChapter instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'startDate': instance.startDate.toIso8601String(),
      'endDate': instance.endDate.toIso8601String(),
      'location': instance.location,
      'segments': instance.segments,
      'metadata': instance.metadata,
      'description': instance.description,
    };

TimelineSegment _$TimelineSegmentFromJson(Map<String, dynamic> json) =>
    TimelineSegment(
      id: json['id'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      location: json['location'] as String?,
      items: (json['items'] as List<dynamic>)
          .map((e) => MediaItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      metadata: json['metadata'] as Map<String, dynamic>,
    );

Map<String, dynamic> _$TimelineSegmentToJson(TimelineSegment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'startDate': instance.startDate.toIso8601String(),
      'endDate': instance.endDate.toIso8601String(),
      'location': instance.location,
      'items': instance.items,
      'metadata': instance.metadata,
    };
