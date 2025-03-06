// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VideoItem _$VideoItemFromJson(Map<String, dynamic> json) => VideoItem(
      id: json['id'] as String,
      path: json['path'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      metadata:
          MediaMetadata.fromJson(json['metadata'] as Map<String, dynamic>),
      analysis:
          MediaAnalysis.fromJson(json['analysis'] as Map<String, dynamic>),
      duration: VideoItem._durationFromJson((json['duration'] as num).toInt()),
      frameRate: (json['frameRate'] as num).toDouble(),
      resolution: json['resolution'] as String,
      codec: json['codec'] as String,
      bitrate: (json['bitrate'] as num).toInt(),
      hasAudio: json['hasAudio'] as bool,
      audioTypes: (json['audioTypes'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      stabilityScore: (json['stabilityScore'] as num?)?.toDouble(),
      detectedActions: (json['detectedActions'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      motionScores: (json['motionScores'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
      sceneTransitions: (json['sceneTransitions'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$VideoItemToJson(VideoItem instance) => <String, dynamic>{
      'id': instance.id,
      'path': instance.path,
      'timestamp': instance.timestamp.toIso8601String(),
      'metadata': instance.metadata.toJson(),
      'analysis': instance.analysis.toJson(),
      'duration': VideoItem._durationToJson(instance.duration),
      'frameRate': instance.frameRate,
      'resolution': instance.resolution,
      'codec': instance.codec,
      'bitrate': instance.bitrate,
      'hasAudio': instance.hasAudio,
      'audioTypes': instance.audioTypes,
      'stabilityScore': instance.stabilityScore,
      'detectedActions': instance.detectedActions,
      'motionScores': instance.motionScores,
      'sceneTransitions': instance.sceneTransitions,
    };
