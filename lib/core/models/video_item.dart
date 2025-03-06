import 'package:json_annotation/json_annotation.dart';
import 'media_item.dart';
import 'media_metadata.dart';
import 'media_analysis.dart';

part 'video_item.g.dart';

@JsonSerializable(explicitToJson: true)
class VideoItem extends MediaItem {
  @override
  final String id;

  @override
  final String path;

  @override
  final DateTime timestamp;

  @override
  @JsonKey(fromJson: MediaMetadata.fromJson)
  final MediaMetadata metadata;

  @override
  @JsonKey(fromJson: MediaAnalysis.fromJson)
  final MediaAnalysis analysis;

  @JsonKey(fromJson: _durationFromJson, toJson: _durationToJson)
  final Duration duration;
  final double frameRate;
  final String resolution;
  final String codec;
  final int bitrate;
  final bool hasAudio;
  final List<String>? audioTypes;
  final double? stabilityScore;
  final List<String>? detectedActions;
  final Map<String, double>? motionScores;
  final List<String>? sceneTransitions;

  @JsonKey(name: 'type')
  final String mediaType = 'video';

  VideoItem({
    required this.id,
    required this.path,
    required this.timestamp,
    required this.metadata,
    required this.analysis,
    required this.duration,
    required this.frameRate,
    required this.resolution,
    required this.codec,
    required this.bitrate,
    required this.hasAudio,
    this.audioTypes,
    this.stabilityScore,
    this.detectedActions,
    this.motionScores,
    this.sceneTransitions,
  });

  factory VideoItem.fromJson(Map<String, dynamic> json) =>
      _$VideoItemFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$VideoItemToJson(this);

  VideoItem copyWith({
    String? id,
    String? path,
    DateTime? timestamp,
    MediaMetadata? metadata,
    MediaAnalysis? mediaAnalysis,
    Duration? duration,
    double? frameRate,
    String? resolution,
    String? codec,
    int? bitrate,
    bool? hasAudio,
    List<String>? audioTypes,
    double? stabilityScore,
    List<String>? detectedActions,
    Map<String, double>? motionScores,
    List<String>? sceneTransitions,
  }) {
    return VideoItem(
      id: id ?? this.id,
      path: path ?? this.path,
      timestamp: timestamp ?? this.timestamp,
      metadata: metadata ?? this.metadata,
      analysis: mediaAnalysis ?? this.analysis,
      duration: duration ?? this.duration,
      frameRate: frameRate ?? this.frameRate,
      resolution: resolution ?? this.resolution,
      codec: codec ?? this.codec,
      bitrate: bitrate ?? this.bitrate,
      hasAudio: hasAudio ?? this.hasAudio,
      audioTypes: audioTypes ?? this.audioTypes,
      stabilityScore: stabilityScore ?? this.stabilityScore,
      detectedActions: detectedActions ?? this.detectedActions,
      motionScores: motionScores ?? this.motionScores,
      sceneTransitions: sceneTransitions ?? this.sceneTransitions,
    );
  }

  static Duration _durationFromJson(int microseconds) =>
      Duration(microseconds: microseconds);

  static int _durationToJson(Duration duration) => duration.inMicroseconds;
}
