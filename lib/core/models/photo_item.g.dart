// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'photo_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PhotoItem _$PhotoItemFromJson(Map<String, dynamic> json) => PhotoItem(
      id: json['id'] as String,
      path: json['path'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      metadata:
          MediaMetadata.fromJson(json['metadata'] as Map<String, dynamic>),
      analysis:
          MediaAnalysis.fromJson(json['analysis'] as Map<String, dynamic>),
      aperture: (json['aperture'] as num?)?.toDouble(),
      shutterSpeed: (json['shutterSpeed'] as num?)?.toDouble(),
      iso: (json['iso'] as num?)?.toInt(),
      focalLength: (json['focalLength'] as num?)?.toDouble(),
      lens: json['lens'] as String?,
      flash: json['flash'] as bool?,
      exposureMode: json['exposureMode'] as String?,
      whiteBalance: json['whiteBalance'] as String?,
      focusDistance: (json['focusDistance'] as num?)?.toDouble(),
      detectedObjects: (json['detectedObjects'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      detectedScenes: (json['detectedScenes'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      dominantColors: (json['dominantColors'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      aestheticScore: (json['aestheticScore'] as num?)?.toDouble(),
      technicalScore: (json['technicalScore'] as num?)?.toDouble(),
      compositionScores:
          (json['compositionScores'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
    );

Map<String, dynamic> _$PhotoItemToJson(PhotoItem instance) => <String, dynamic>{
      'id': instance.id,
      'path': instance.path,
      'timestamp': instance.timestamp.toIso8601String(),
      'metadata': instance.metadata.toJson(),
      'analysis': instance.analysis.toJson(),
      'aperture': instance.aperture,
      'shutterSpeed': instance.shutterSpeed,
      'iso': instance.iso,
      'focalLength': instance.focalLength,
      'lens': instance.lens,
      'flash': instance.flash,
      'exposureMode': instance.exposureMode,
      'whiteBalance': instance.whiteBalance,
      'focusDistance': instance.focusDistance,
      'detectedObjects': instance.detectedObjects,
      'detectedScenes': instance.detectedScenes,
      'dominantColors': instance.dominantColors,
      'aestheticScore': instance.aestheticScore,
      'technicalScore': instance.technicalScore,
      'compositionScores': instance.compositionScores,
    };
