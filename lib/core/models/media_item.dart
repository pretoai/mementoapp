import 'package:json_annotation/json_annotation.dart';
import 'media_metadata.dart' as meta;
import 'media_analysis.dart' as ma;
import 'photo_item.dart';
import 'video_item.dart';

part 'media_item.g.dart';

mixin MediaItemMixin {
  String get id;
  String get path;
  DateTime get timestamp;
  meta.MediaMetadata get metadata;
  ma.MediaAnalysis get analysis;
  Map<String, dynamic> toJson();
}

abstract class MediaItem with MediaItemMixin {
  const MediaItem();

  factory MediaItem.fromJson(Map<String, dynamic> json) {
    final type = json['type'] as String?;
    switch (type) {
      case 'photo':
        return PhotoItem.fromJson(json);
      case 'video':
        return VideoItem.fromJson(json);
      default:
        throw ArgumentError('Unknown media type: $type');
    }
  }
}

enum SegmentType {
  photo,
  video,
  mixed,
  location,
  activity,
  event,
  theme,
  time,
}

@JsonSerializable()
class DetectedObject {
  final String label;
  final double confidence;
  final BoundingBox boundingBox;

  DetectedObject({
    required this.label,
    required this.confidence,
    required this.boundingBox,
  });

  factory DetectedObject.fromJson(Map<String, dynamic> json) =>
      _$DetectedObjectFromJson(json);

  Map<String, dynamic> toJson() => _$DetectedObjectToJson(this);
}

@JsonSerializable()
class DetectedFace {
  final BoundingBox boundingBox;
  final double? confidence;
  final bool? isSmiling;
  final String? emotion;
  final double? age;
  final String? gender;
  final Map<String, double>? landmarks;

  DetectedFace({
    required this.boundingBox,
    this.confidence,
    this.isSmiling,
    this.emotion,
    this.age,
    this.gender,
    this.landmarks,
  });

  factory DetectedFace.fromJson(Map<String, dynamic> json) =>
      _$DetectedFaceFromJson(json);

  Map<String, dynamic> toJson() => _$DetectedFaceToJson(this);
}

@JsonSerializable()
class BoundingBox {
  final double x;
  final double y;
  final double width;
  final double height;

  BoundingBox({
    required this.x,
    required this.y,
    required this.width,
    required this.height,
  });

  factory BoundingBox.fromJson(Map<String, dynamic> json) =>
      _$BoundingBoxFromJson(json);

  Map<String, dynamic> toJson() => _$BoundingBoxToJson(this);
}
