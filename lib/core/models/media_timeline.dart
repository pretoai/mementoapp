import 'package:json_annotation/json_annotation.dart';
import 'media_item.dart';

part 'media_timeline.g.dart';

enum SegmentType {
  photo,
  video,
  mixed, location, activity, event, theme, time,
}

@JsonSerializable()
class MediaTimeline {
  final String id;
  final String title;
  final DateTime startDate;
  final DateTime endDate;
  final List<TimelineChapter> chapters;
  final Map<String, dynamic> metadata;
  final String? description;
  final String? coverImagePath;

  MediaTimeline({
    required this.id,
    required this.title,
    required this.startDate,
    required this.endDate,
    required this.chapters,
    required this.metadata,
    this.description,
    this.coverImagePath,
  });

  factory MediaTimeline.fromJson(Map<String, dynamic> json) =>
      _$MediaTimelineFromJson(json);

  Map<String, dynamic> toJson() => _$MediaTimelineToJson(this);
}

@JsonSerializable()
class TimelineChapter {
  final String id;
  final String? title;
  final DateTime startDate;
  final DateTime endDate;
  final String? location;
  final List<TimelineSegment> segments;
  final Map<String, dynamic> metadata;
  final String? description;

  TimelineChapter({
    required this.id,
    this.title,
    required this.startDate,
    required this.endDate,
    this.location,
    required this.segments,
    required this.metadata,
    this.description,
  });

  factory TimelineChapter.fromJson(Map<String, dynamic> json) =>
      _$TimelineChapterFromJson(json);

  Map<String, dynamic> toJson() => _$TimelineChapterToJson(this);
}

@JsonSerializable()
class TimelineSegment {
  final String id;
  final DateTime startDate;
  final DateTime endDate;
  final String? location;
  final List<MediaItem> items;
  final Map<String, dynamic> metadata;

  TimelineSegment({
    required this.id,
    required this.startDate,
    required this.endDate,
    this.location,
    required this.items,
    required this.metadata,
  });

  factory TimelineSegment.fromJson(Map<String, dynamic> json) =>
      _$TimelineSegmentFromJson(json);

  Map<String, dynamic> toJson() => _$TimelineSegmentToJson(this);
}

extension SegmentTypeX on SegmentType {
  String get displayName {
    switch (this) {
      case SegmentType.photo:
        return 'Photo';
      case SegmentType.video:
        return 'Video';
      case SegmentType.mixed:
        return 'Mixed';
      case SegmentType.location:
      case SegmentType.activity:
      case SegmentType.event:
      case SegmentType.theme:
      case SegmentType.time:
        return '';
    }
  }
} 