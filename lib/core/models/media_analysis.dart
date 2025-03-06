import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'media_analysis.freezed.dart';
part 'media_analysis.g.dart';

@freezed
class MediaAnalysis with _$MediaAnalysis {
  const factory MediaAnalysis({
    // Scene analysis
    required String sceneType, // e.g., "beach", "city", "mountain"
    required List<String> tags, // e.g., ["sunset", "ocean", "palm trees"]
    required List<DetectedObject> objects,
    required List<DetectedFace> faces,

    // Technical analysis
    required double compositionScore, // 0-1 score for rule of thirds, etc.
    required double exposureScore, // 0-1 score for proper exposure
    required double sharpnessScore, // 0-1 score for focus/sharpness
    required String lightingCondition, // e.g., "golden hour", "harsh midday"

    // Emotional/contextual analysis
    required String dominantMood, // e.g., "peaceful", "energetic"
    required double actionLevel, // 0-1 score for amount of motion/action
    required bool isSignificantMoment, // true for key moments in the timeline

    // Video-specific analysis
    List<String>? audioTypes, // e.g., ["speech", "music", "ambient"]
    List<String>? detectedActions, // e.g., ["walking", "swimming"]
    List<TimelineMarker>? keyMoments, // significant moments in the video

    // Additional analysis data
    Map<String, dynamic>? additionalData,
  }) = _MediaAnalysis;

  factory MediaAnalysis.fromJson(Map<String, dynamic> json) =>
      _$MediaAnalysisFromJson(json);
}

@freezed
class DetectedObject with _$DetectedObject {
  const factory DetectedObject({
    required String label,
    required double confidence,
    required BoundingBox boundingBox,
  }) = _DetectedObject;

  factory DetectedObject.fromJson(Map<String, dynamic> json) =>
      _$DetectedObjectFromJson(json);
}

@freezed
class DetectedFace with _$DetectedFace {
  const factory DetectedFace({
    required BoundingBox boundingBox,
    double? confidence,
    bool? isSmiling,
    String? emotion,
    double? age,
    String? gender,
    Map<String, double>? landmarks,
  }) = _DetectedFace;

  factory DetectedFace.fromJson(Map<String, dynamic> json) =>
      _$DetectedFaceFromJson(json);
}

@freezed
class BoundingBox with _$BoundingBox {
  const factory BoundingBox({
    required double x,
    required double y,
    required double width,
    required double height,
  }) = _BoundingBox;

  factory BoundingBox.fromJson(Map<String, dynamic> json) =>
      _$BoundingBoxFromJson(json);
}

@freezed
class TimelineMarker with _$TimelineMarker {
  const factory TimelineMarker({
    required Duration timestamp,
    required String description,
    required String type, // e.g., "action", "scene_change", "highlight"
    required double significance, // 0-1 score of importance
  }) = _TimelineMarker;

  factory TimelineMarker.fromJson(Map<String, dynamic> json) =>
      _$TimelineMarkerFromJson(json);
}
