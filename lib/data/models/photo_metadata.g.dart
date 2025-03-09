// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'photo_metadata.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PhotoMetadataImpl _$$PhotoMetadataImplFromJson(Map<String, dynamic> json) =>
    _$PhotoMetadataImpl(
      photoId: json['photoId'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      detectedObjects: (json['detectedObjects'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      people:
          (json['people'] as List<dynamic>).map((e) => e as String).toList(),
      dominantMood: json['dominantMood'] as String,
      sceneAttributes: (json['sceneAttributes'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
      location: json['location'] as String?,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      weatherData: (json['weatherData'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
    );

Map<String, dynamic> _$$PhotoMetadataImplToJson(_$PhotoMetadataImpl instance) =>
    <String, dynamic>{
      'photoId': instance.photoId,
      'timestamp': instance.timestamp.toIso8601String(),
      'detectedObjects': instance.detectedObjects,
      'people': instance.people,
      'dominantMood': instance.dominantMood,
      'sceneAttributes': instance.sceneAttributes,
      'location': instance.location,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'weatherData': instance.weatherData,
    };

_$StoryBatchImpl _$$StoryBatchImplFromJson(Map<String, dynamic> json) =>
    _$StoryBatchImpl(
      batchId: json['batchId'] as String,
      photos: (json['photos'] as List<dynamic>)
          .map((e) => PhotoMetadata.fromJson(e as Map<String, dynamic>))
          .toList(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      userId: json['userId'] as String,
      isProcessed: json['isProcessed'] as bool? ?? false,
      generatedStory: json['generatedStory'] as String?,
      error: json['error'] as String?,
    );

Map<String, dynamic> _$$StoryBatchImplToJson(_$StoryBatchImpl instance) =>
    <String, dynamic>{
      'batchId': instance.batchId,
      'photos': instance.photos,
      'createdAt': instance.createdAt.toIso8601String(),
      'userId': instance.userId,
      'isProcessed': instance.isProcessed,
      'generatedStory': instance.generatedStory,
      'error': instance.error,
    };
