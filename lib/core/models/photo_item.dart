import 'package:json_annotation/json_annotation.dart';
import 'media_item.dart';
import 'media_metadata.dart';
import 'media_analysis.dart';

part 'photo_item.g.dart';

@JsonSerializable(explicitToJson: true)
class PhotoItem extends MediaItem {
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

  final double? aperture;
  final double? shutterSpeed;
  final int? iso;
  final double? focalLength;
  final String? lens;
  final bool? flash;
  final String? exposureMode;
  final String? whiteBalance;
  final double? focusDistance;
  final List<String>? detectedObjects;
  final List<String>? detectedScenes;
  final List<String>? dominantColors;
  final double? aestheticScore;
  final double? technicalScore;
  final Map<String, double>? compositionScores;

  @JsonKey(name: 'type')
  final String mediaType = 'photo';

  PhotoItem({
    required this.id,
    required this.path,
    required this.timestamp,
    required this.metadata,
    required this.analysis,
    this.aperture,
    this.shutterSpeed,
    this.iso,
    this.focalLength,
    this.lens,
    this.flash,
    this.exposureMode,
    this.whiteBalance,
    this.focusDistance,
    this.detectedObjects,
    this.detectedScenes,
    this.dominantColors,
    this.aestheticScore,
    this.technicalScore,
    this.compositionScores,
  });

  factory PhotoItem.fromJson(Map<String, dynamic> json) =>
      _$PhotoItemFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$PhotoItemToJson(this);

  PhotoItem copyWith({
    String? id,
    String? path,
    DateTime? timestamp,
    MediaMetadata? metadata,
    MediaAnalysis? mediaAnalysis,
    double? aperture,
    double? shutterSpeed,
    int? iso,
    double? focalLength,
    String? lens,
    bool? flash,
    String? exposureMode,
    String? whiteBalance,
    double? focusDistance,
    List<String>? detectedObjects,
    List<String>? detectedScenes,
    List<String>? dominantColors,
    double? aestheticScore,
    double? technicalScore,
    Map<String, double>? compositionScores,
  }) {
    return PhotoItem(
      id: id ?? this.id,
      path: path ?? this.path,
      timestamp: timestamp ?? this.timestamp,
      metadata: metadata ?? this.metadata,
      analysis: mediaAnalysis ?? this.analysis,
      aperture: aperture ?? this.aperture,
      shutterSpeed: shutterSpeed ?? this.shutterSpeed,
      iso: iso ?? this.iso,
      focalLength: focalLength ?? this.focalLength,
      lens: lens ?? this.lens,
      flash: flash ?? this.flash,
      exposureMode: exposureMode ?? this.exposureMode,
      whiteBalance: whiteBalance ?? this.whiteBalance,
      focusDistance: focusDistance ?? this.focusDistance,
      detectedObjects: detectedObjects ?? this.detectedObjects,
      detectedScenes: detectedScenes ?? this.detectedScenes,
      dominantColors: dominantColors ?? this.dominantColors,
      aestheticScore: aestheticScore ?? this.aestheticScore,
      technicalScore: technicalScore ?? this.technicalScore,
      compositionScores: compositionScores ?? this.compositionScores,
    );
  }
}
