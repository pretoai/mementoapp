// ignore_for_file: avoid_print

import 'dart:io';
import 'package:exif/exif.dart';
import 'package:image/image.dart' as img;
import 'package:path/path.dart' as path;
import '../models/media_metadata.dart';
import '../models/media_analysis.dart';
import '../utils/tf_object_detector.dart' as tf;

class PhotoAnalyzerService {
  final tf.TFObjectDetector _objectDetector;

  PhotoAnalyzerService({
    required tf.TFObjectDetector objectDetector,
  }) : _objectDetector = objectDetector;

  Future<MediaMetadata> extractMetadata(String imagePath) async {
    final file = File(imagePath);
    final bytes = await file.readAsBytes();
    final tags = await readExifFromBytes(bytes);

    // Extract EXIF data
    final dateTaken = _extractDateTime(tags) ?? DateTime.now();
    final gpsData = _extractGPSData(tags);
    final cameraData = _extractCameraData(tags);

    // Get image dimensions
    final image = img.decodeImage(bytes);
    if (image == null) {
      throw Exception('Failed to decode image');
    }

    return MediaMetadata(
      dateTaken: dateTaken,
      latitude: gpsData['latitude'] as double?,
      longitude: gpsData['longitude'] as double?,
      altitude: gpsData['altitude'] as double?,
      deviceMake: cameraData['make'] as String?,
      deviceModel: cameraData['model'] as String?,
      aperture: cameraData['aperture'] as double?,
      shutterSpeed: cameraData['shutterSpeed'] as double?,
      iso: cameraData['iso'] as int?,
      focalLength: cameraData['focalLength'] as double?,
      lens: cameraData['lens'] as String?,
      flash: cameraData['flash'] as bool?,
      width: image.width,
      height: image.height,
      mimeType: _getMimeType(imagePath),
      fileSize: await file.length(),
    );
  }

  Future<MediaAnalysis> analyzeContent(String imagePath) async {
    // Detect objects and faces
    final objects = await _objectDetector.detectObjects(imagePath);
    final faces = await _objectDetector.detectFaces(imagePath);

    // Convert detections to our model classes
    final detectedObjects = objects
        .map((obj) => DetectedObject(
              label: obj.label,
              confidence: obj.confidence,
              boundingBox: BoundingBox(
                x: obj.boundingBox.left,
                y: obj.boundingBox.top,
                width: obj.boundingBox.right - obj.boundingBox.left,
                height: obj.boundingBox.bottom - obj.boundingBox.top,
              ),
            ))
        .toList();

    final detectedFaces = faces
        .map((face) => DetectedFace(
              boundingBox: BoundingBox(
                x: face.boundingBox.left,
                y: face.boundingBox.top,
                width: face.boundingBox.right - face.boundingBox.left,
                height: face.boundingBox.bottom - face.boundingBox.top,
              ),
              confidence: face.confidence,
            ))
        .toList();

    // Analyze scene and generate tags
    final sceneInfo = _analyzeScene(detectedObjects);

    return MediaAnalysis(
      sceneType: sceneInfo['type'] as String,
      tags: List<String>.from(sceneInfo['tags'] as List),
      objects: detectedObjects,
      faces: detectedFaces,
      compositionScore: await _analyzeComposition(imagePath),
      exposureScore: await _analyzeExposure(imagePath),
      sharpnessScore: await _analyzeSharpness(imagePath),
      lightingCondition: await _analyzeLighting(imagePath),
      dominantMood: _inferMood(detectedObjects, detectedFaces),
      actionLevel: _calculateActionLevel(detectedObjects),
      isSignificantMoment: _isSignificantMoment(detectedObjects, detectedFaces),
    );
  }

  DateTime? _extractDateTime(Map<String, IfdTag> tags) {
    final dateTag =
        tags['EXIF DateTimeOriginal'] ?? tags['EXIF DateTimeDigitized'];
    if (dateTag != null) {
      try {
        final parts = dateTag.toString().split(' ');
        final dateParts = parts[0].split(':');
        final timeParts = parts[1].split(':');

        return DateTime(
          int.parse(dateParts[0]),
          int.parse(dateParts[1]),
          int.parse(dateParts[2]),
          int.parse(timeParts[0]),
          int.parse(timeParts[1]),
          int.parse(timeParts[2]),
        );
      } catch (e) {
        print('Error parsing date: $e');
      }
    }
    return null;
  }

  Map<String, dynamic> _extractGPSData(Map<String, IfdTag> tags) {
    double? latitude;
    double? longitude;
    double? altitude;

    try {
      if (tags['GPS GPSLatitude'] != null &&
          tags['GPS GPSLatitudeRef'] != null) {
        final latParts = tags['GPS GPSLatitude']!.values as List<Ratio>;
        final latRef = tags['GPS GPSLatitudeRef']!.toString();

        latitude = _convertToDecimalDegrees(latParts, latRef == 'N');
      }

      if (tags['GPS GPSLongitude'] != null &&
          tags['GPS GPSLongitudeRef'] != null) {
        final lonParts = tags['GPS GPSLongitude']!.values as List<Ratio>;
        final lonRef = tags['GPS GPSLongitudeRef']!.toString();

        longitude = _convertToDecimalDegrees(lonParts, lonRef == 'E');
      }

      if (tags['GPS GPSAltitude'] != null) {
        final altRatio = tags['GPS GPSAltitude']!.values as Ratio;
        altitude = altRatio.numerator / altRatio.denominator;
      }
    } catch (e) {
      print('Error extracting GPS data: $e');
    }

    return {
      'latitude': latitude,
      'longitude': longitude,
      'altitude': altitude,
    };
  }

  double _convertToDecimalDegrees(List<Ratio> dms, bool positive) {
    final degrees = dms[0].numerator / dms[0].denominator;
    final minutes = dms[1].numerator / dms[1].denominator;
    final seconds = dms[2].numerator / dms[2].denominator;

    final decimal = degrees + (minutes / 60.0) + (seconds / 3600.0);
    return positive ? decimal : -decimal;
  }

  Map<String, dynamic> _extractCameraData(Map<String, IfdTag> tags) {
    return {
      'make': tags['Image Make']?.toString(),
      'model': tags['Image Model']?.toString(),
      'aperture': _extractAperture(tags),
      'shutterSpeed': _extractShutterSpeed(tags),
      'iso': _extractISO(tags),
      'focalLength': _extractFocalLength(tags),
      'lens': tags['EXIF LensModel']?.toString(),
      'flash': _extractFlash(tags),
    };
  }

  double? _extractAperture(Map<String, IfdTag> tags) {
    final tag = tags['EXIF FNumber'] ?? tags['EXIF ApertureValue'];
    if (tag != null) {
      try {
        final ratio = tag.values as Ratio;
        return ratio.numerator / ratio.denominator;
      } catch (e) {
        print('Error extracting aperture: $e');
      }
    }
    return null;
  }

  double? _extractShutterSpeed(Map<String, IfdTag> tags) {
    final tag = tags['EXIF ExposureTime'] ?? tags['EXIF ShutterSpeedValue'];
    if (tag != null) {
      try {
        final ratio = tag.values as Ratio;
        return ratio.numerator / ratio.denominator;
      } catch (e) {
        print('Error extracting shutter speed: $e');
      }
    }
    return null;
  }

  int? _extractISO(Map<String, IfdTag> tags) {
    final tag = tags['EXIF ISOSpeedRatings'];
    if (tag != null) {
      try {
        return int.parse(tag.toString());
      } catch (e) {
        print('Error extracting ISO: $e');
      }
    }
    return null;
  }

  double? _extractFocalLength(Map<String, IfdTag> tags) {
    final tag = tags['EXIF FocalLength'];
    if (tag != null) {
      try {
        final ratio = tag.values as Ratio;
        return ratio.numerator / ratio.denominator;
      } catch (e) {
        print('Error extracting focal length: $e');
      }
    }
    return null;
  }

  bool? _extractFlash(Map<String, IfdTag> tags) {
    final tag = tags['EXIF Flash'];
    if (tag != null) {
      try {
        final value = int.parse(tag.toString());
        return value & 1 == 1; // Check if flash fired (bit 0)
      } catch (e) {
        print('Error extracting flash info: $e');
      }
    }
    return null;
  }

  String _getMimeType(String filePath) {
    final ext = path.extension(filePath).toLowerCase();
    switch (ext) {
      case '.jpg':
      case '.jpeg':
        return 'image/jpeg';
      case '.png':
        return 'image/png';
      case '.gif':
        return 'image/gif';
      case '.webp':
        return 'image/webp';
      case '.heic':
        return 'image/heic';
      default:
        return 'application/octet-stream';
    }
  }

  Map<String, dynamic> _analyzeScene(List<DetectedObject> objects) {
    final objectLabels = objects.map((obj) => obj.label).toList();
    final tags = <String>{};
    String sceneType = 'unknown';

    // Add all object labels as tags
    tags.addAll(objectLabels);

    // Determine scene type based on detected objects
    if (objectLabels.contains('beach') ||
        objectLabels.contains('ocean') ||
        objectLabels.contains('sand')) {
      sceneType = 'beach';
      tags.add('coastal');
    } else if (objectLabels.contains('mountain') ||
        objectLabels.contains('hill') ||
        objectLabels.contains('rock')) {
      sceneType = 'mountain';
      tags.add('nature');
    } else if (objectLabels.contains('building') ||
        objectLabels.contains('skyscraper') ||
        objectLabels.contains('street')) {
      sceneType = 'urban';
      tags.add('city');
    } else if (objectLabels.contains('tree') ||
        objectLabels.contains('flower') ||
        objectLabels.contains('grass')) {
      sceneType = 'nature';
      tags.add('outdoors');
    } else if (objectLabels.contains('table') ||
        objectLabels.contains('chair') ||
        objectLabels.contains('bed')) {
      sceneType = 'indoor';
      tags.add('interior');
    }

    return {
      'type': sceneType,
      'tags': tags.toList(),
    };
  }

  Future<double> _analyzeComposition(String imagePath) async {
    // TODO: Implement composition analysis using rule of thirds, symmetry, etc.
    return 0.8; // Placeholder
  }

  Future<double> _analyzeExposure(String imagePath) async {
    // TODO: Implement exposure analysis using histogram analysis
    return 0.8; // Placeholder
  }

  Future<double> _analyzeSharpness(String imagePath) async {
    // TODO: Implement sharpness analysis using edge detection
    return 0.8; // Placeholder
  }

  Future<String> _analyzeLighting(String imagePath) async {
    // TODO: Implement lighting condition analysis
    return 'natural light'; // Placeholder
  }

  String _inferMood(List<DetectedObject> objects, List<DetectedFace> faces) {
    // TODO: Implement mood inference based on scene content and faces
    return 'neutral'; // Placeholder
  }

  double _calculateActionLevel(List<DetectedObject> objects) {
    // TODO: Implement action level calculation based on object types and positions
    return 0.5; // Placeholder
  }

  bool _isSignificantMoment(
      List<DetectedObject> objects, List<DetectedFace> faces) {
    // Consider it significant if there are people or interesting objects
    return faces.isNotEmpty || objects.length > 3;
  }
}
