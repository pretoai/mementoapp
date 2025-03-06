// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DetectedObject _$DetectedObjectFromJson(Map<String, dynamic> json) =>
    DetectedObject(
      label: json['label'] as String,
      confidence: (json['confidence'] as num).toDouble(),
      boundingBox:
          BoundingBox.fromJson(json['boundingBox'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DetectedObjectToJson(DetectedObject instance) =>
    <String, dynamic>{
      'label': instance.label,
      'confidence': instance.confidence,
      'boundingBox': instance.boundingBox,
    };

DetectedFace _$DetectedFaceFromJson(Map<String, dynamic> json) => DetectedFace(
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

Map<String, dynamic> _$DetectedFaceToJson(DetectedFace instance) =>
    <String, dynamic>{
      'boundingBox': instance.boundingBox,
      'confidence': instance.confidence,
      'isSmiling': instance.isSmiling,
      'emotion': instance.emotion,
      'age': instance.age,
      'gender': instance.gender,
      'landmarks': instance.landmarks,
    };

BoundingBox _$BoundingBoxFromJson(Map<String, dynamic> json) => BoundingBox(
      x: (json['x'] as num).toDouble(),
      y: (json['y'] as num).toDouble(),
      width: (json['width'] as num).toDouble(),
      height: (json['height'] as num).toDouble(),
    );

Map<String, dynamic> _$BoundingBoxToJson(BoundingBox instance) =>
    <String, dynamic>{
      'x': instance.x,
      'y': instance.y,
      'width': instance.width,
      'height': instance.height,
    };
