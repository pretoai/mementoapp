// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_metadata.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MediaMetadataImpl _$$MediaMetadataImplFromJson(Map<String, dynamic> json) =>
    _$MediaMetadataImpl(
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      altitude: (json['altitude'] as num?)?.toDouble(),
      locationName: json['locationName'] as String?,
      country: json['country'] as String?,
      city: json['city'] as String?,
      dateTaken: DateTime.parse(json['dateTaken'] as String),
      deviceMake: json['deviceMake'] as String?,
      deviceModel: json['deviceModel'] as String?,
      aperture: (json['aperture'] as num?)?.toDouble(),
      shutterSpeed: (json['shutterSpeed'] as num?)?.toDouble(),
      iso: (json['iso'] as num?)?.toInt(),
      focalLength: (json['focalLength'] as num?)?.toDouble(),
      lens: json['lens'] as String?,
      flash: json['flash'] as bool?,
      duration: json['duration'] == null
          ? null
          : Duration(microseconds: (json['duration'] as num).toInt()),
      fps: (json['fps'] as num?)?.toDouble(),
      codec: json['codec'] as String?,
      bitrate: (json['bitrate'] as num?)?.toInt(),
      width: (json['width'] as num).toInt(),
      height: (json['height'] as num).toInt(),
      mimeType: json['mimeType'] as String,
      fileSize: (json['fileSize'] as num).toInt(),
      weatherCondition: json['weatherCondition'] as String?,
      temperature: (json['temperature'] as num?)?.toDouble(),
      additionalData: json['additionalData'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$MediaMetadataImplToJson(_$MediaMetadataImpl instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'altitude': instance.altitude,
      'locationName': instance.locationName,
      'country': instance.country,
      'city': instance.city,
      'dateTaken': instance.dateTaken.toIso8601String(),
      'deviceMake': instance.deviceMake,
      'deviceModel': instance.deviceModel,
      'aperture': instance.aperture,
      'shutterSpeed': instance.shutterSpeed,
      'iso': instance.iso,
      'focalLength': instance.focalLength,
      'lens': instance.lens,
      'flash': instance.flash,
      'duration': instance.duration?.inMicroseconds,
      'fps': instance.fps,
      'codec': instance.codec,
      'bitrate': instance.bitrate,
      'width': instance.width,
      'height': instance.height,
      'mimeType': instance.mimeType,
      'fileSize': instance.fileSize,
      'weatherCondition': instance.weatherCondition,
      'temperature': instance.temperature,
      'additionalData': instance.additionalData,
    };
