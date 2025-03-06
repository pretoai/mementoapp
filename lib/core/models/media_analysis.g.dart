// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_analysis.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MediaAnalysisImpl _$$MediaAnalysisImplFromJson(Map<String, dynamic> json) =>
    _$MediaAnalysisImpl(
      sceneType: json['sceneType'] as String,
      tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
      objects: (json['objects'] as List<dynamic>)
          .map((e) => DetectedObject.fromJson(e as Map<String, dynamic>))
          .toList(),
      faces: (json['faces'] as List<dynamic>)
          .map((e) => DetectedFace.fromJson(e as Map<String, dynamic>))
          .toList(),
      compositionScore: (json['compositionScore'] as num).toDouble(),
      exposureScore: (json['exposureScore'] as num).toDouble(),
      sharpnessScore: (json['sharpnessScore'] as num).toDouble(),
      lightingCondition: json['lightingCondition'] as String,
      dominantMood: json['dominantMood'] as String,
      actionLevel: (json['actionLevel'] as num).toDouble(),
      isSignificantMoment: json['isSignificantMoment'] as bool,
      audioTypes: (json['audioTypes'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      detectedActions: (json['detectedActions'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      keyMoments: (json['keyMoments'] as List<dynamic>?)
          ?.map((e) => TimelineMarker.fromJson(e as Map<String, dynamic>))
          .toList(),
      additionalData: json['additionalData'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$MediaAnalysisImplToJson(_$MediaAnalysisImpl instance) =>
    <String, dynamic>{
      'sceneType': instance.sceneType,
      'tags': instance.tags,
      'objects': instance.objects,
      'faces': instance.faces,
      'compositionScore': instance.compositionScore,
      'exposureScore': instance.exposureScore,
      'sharpnessScore': instance.sharpnessScore,
      'lightingCondition': instance.lightingCondition,
      'dominantMood': instance.dominantMood,
      'actionLevel': instance.actionLevel,
      'isSignificantMoment': instance.isSignificantMoment,
      'audioTypes': instance.audioTypes,
      'detectedActions': instance.detectedActions,
      'keyMoments': instance.keyMoments,
      'additionalData': instance.additionalData,
    };

_$DetectedObjectImpl _$$DetectedObjectImplFromJson(Map<String, dynamic> json) =>
    _$DetectedObjectImpl(
      label: json['label'] as String,
      confidence: (json['confidence'] as num).toDouble(),
      boundingBox:
          BoundingBox.fromJson(json['boundingBox'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$DetectedObjectImplToJson(
        _$DetectedObjectImpl instance) =>
    <String, dynamic>{
      'label': instance.label,
      'confidence': instance.confidence,
      'boundingBox': instance.boundingBox,
    };

_$DetectedFaceImpl _$$DetectedFaceImplFromJson(Map<String, dynamic> json) =>
    _$DetectedFaceImpl(
      boundingBox:
          BoundingBox.fromJson(json['boundingBox'] as Map<String, dynamic>),
      confidence: (json['confidence'] as num?)?.toDouble(),
      isSmiling: json['isSmiling'] as bool?,
      emotion: json['emotion'] as String?,
      age: (json['age'] as num?)?.toDouble(),
      gender: json['gender'] as String?,
      landmarks: (json['landmarks'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
    );

Map<String, dynamic> _$$DetectedFaceImplToJson(_$DetectedFaceImpl instance) =>
    <String, dynamic>{
      'boundingBox': instance.boundingBox,
      'confidence': instance.confidence,
      'isSmiling': instance.isSmiling,
      'emotion': instance.emotion,
      'age': instance.age,
      'gender': instance.gender,
      'landmarks': instance.landmarks,
    };

_$BoundingBoxImpl _$$BoundingBoxImplFromJson(Map<String, dynamic> json) =>
    _$BoundingBoxImpl(
      x: (json['x'] as num).toDouble(),
      y: (json['y'] as num).toDouble(),
      width: (json['width'] as num).toDouble(),
      height: (json['height'] as num).toDouble(),
    );

Map<String, dynamic> _$$BoundingBoxImplToJson(_$BoundingBoxImpl instance) =>
    <String, dynamic>{
      'x': instance.x,
      'y': instance.y,
      'width': instance.width,
      'height': instance.height,
    };

_$TimelineMarkerImpl _$$TimelineMarkerImplFromJson(Map<String, dynamic> json) =>
    _$TimelineMarkerImpl(
      timestamp: Duration(microseconds: (json['timestamp'] as num).toInt()),
      description: json['description'] as String,
      type: json['type'] as String,
      significance: (json['significance'] as num).toDouble(),
    );

Map<String, dynamic> _$$TimelineMarkerImplToJson(
        _$TimelineMarkerImpl instance) =>
    <String, dynamic>{
      'timestamp': instance.timestamp.inMicroseconds,
      'description': instance.description,
      'type': instance.type,
      'significance': instance.significance,
    };
