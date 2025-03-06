import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'media_metadata.freezed.dart';
part 'media_metadata.g.dart';

@freezed
class MediaMetadata with _$MediaMetadata {
  const factory MediaMetadata({
    // Location data
    double? latitude,
    double? longitude,
    double? altitude,
    String? locationName,
    String? country,
    String? city,

    // Technical data
    required DateTime dateTaken,
    String? deviceMake,
    String? deviceModel,

    // Photo-specific data
    double? aperture, // f-number
    double? shutterSpeed, // in seconds
    int? iso,
    double? focalLength, // in mm
    String? lens,
    bool? flash,

    // Video-specific data
    Duration? duration,
    double? fps,
    String? codec,
    int? bitrate, // in bits per second

    // Common technical data
    required int width,
    required int height,
    required String mimeType,
    required int fileSize, // in bytes

    // Weather data (can be fetched based on location and time)
    String? weatherCondition,
    double? temperature, // in Celsius

    // Additional context
    Map<String, dynamic>? additionalData,
  }) = _MediaMetadata;

  factory MediaMetadata.fromJson(Map<String, dynamic> json) =>
      _$MediaMetadataFromJson(json);
}
