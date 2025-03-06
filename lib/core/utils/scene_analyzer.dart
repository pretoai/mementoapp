// ignore_for_file: avoid_print

import '../models/photo_metadata.dart';
import 'time_utils.dart';
import 'tf_scene_analyzer.dart';

class SceneAnalyzer {
  static final TFSceneAnalyzer _tfAnalyzer = TFSceneAnalyzer();
  static bool _isInitialized = false;

  static Future<void> initialize() async {
    if (!_isInitialized) {
      await _tfAnalyzer.initialize();
      _isInitialized = true;
    }
  }

  static Future<String> detectScene(PhotoMetadata photo, String imagePath) async {
    if (!_isInitialized) {
      await initialize();
    }

    // First try TensorFlow-based scene detection
    try {
      final sceneConfidences = await _tfAnalyzer.analyzeImage(imagePath);
      final bestScene = sceneConfidences.entries
          .reduce((a, b) => a.value > b.value ? a : b)
          .key;
      
      if (sceneConfidences[bestScene]! > 0.7) {
        return bestScene;
      }
    } catch (e) {
      print('TensorFlow analysis failed, falling back to metadata analysis: $e');
    }

    // Fall back to metadata-based detection if TF fails or confidence is low
    if (photo.focalLength == null && photo.aperture == null) {
      return 'general';
    }

    // Convert focal length to numeric value
    final focalLengthNum = double.tryParse(
      photo.focalLength?.replaceAll('mm', '') ?? '0'
    ) ?? 0;

    // Convert aperture to numeric value
    final apertureNum = double.tryParse(
      photo.aperture?.replaceAll('f/', '') ?? '0'
    ) ?? 0;

    // Night photography detection
    if (photo.dateTaken != null && 
        TimeUtils.getLightCondition(photo.dateTaken!) == 'night' &&
        (photo.iso != null && int.parse(photo.iso!) > 1600)) {
      return 'night';
    }

    // Landscape detection
    if (focalLengthNum <= 35 && apertureNum >= 8) {
      return 'landscape';
    }

    // Portrait detection
    if ((focalLengthNum >= 50 && focalLengthNum <= 85) && apertureNum <= 2.8) {
      return 'portrait';
    }

    // Macro detection
    if (focalLengthNum >= 90 && focalLengthNum <= 105 && apertureNum <= 4) {
      return 'macro';
    }

    // Action/Sports detection
    if (photo.shutterSpeed != null) {
      final speed = _parseShutterSpeed(photo.shutterSpeed!);
      if (speed <= 1/500) {
        return 'action';
      }
    }

    // Architecture detection
    if (focalLengthNum <= 24 || focalLengthNum >= 200) {
      return 'architecture';
    }

    return 'general';
  }

  static Future<String> getSceneDescription(String scene, PhotoMetadata photo, String imagePath) async {
    if (!_isInitialized) {
      await initialize();
    }

    // Get composition analysis
    final composition = await _tfAnalyzer.analyzeComposition(imagePath);
    final compositionDesc = _getCompositionDescription(composition);

    final baseDescription = _getBaseSceneDescription(scene);
    return compositionDesc.isEmpty ? baseDescription : '$baseDescription $compositionDesc';
  }

  static String _getBaseSceneDescription(String scene) {
    switch (scene) {
      case 'beach':
        return 'enjoying the coastal scenery';
      case 'sunset':
        return 'capturing the golden hour beauty';
      case 'mountain':
        return 'exploring the majestic peaks';
      case 'city':
        return 'experiencing urban life';
      case 'forest':
        return 'wandering through nature';
      case 'indoor':
        return 'discovering interior spaces';
      case 'street':
        return 'observing street life';
      case 'architecture':
        return 'admiring architectural beauty';
      case 'food':
        return 'savoring local cuisine';
      case 'people':
        return 'connecting with locals';
      case 'wildlife':
        return 'encountering local fauna';
      case 'waterfall':
        return 'witnessing natural wonders';
      case 'night':
        return 'exploring after dark';
      case 'snow':
        return 'experiencing winter beauty';
      case 'desert':
        return 'traversing arid landscapes';
      default:
        return 'taking in the sights';
    }
  }

  static String _getCompositionDescription(Map<String, double> composition) {
    final descriptions = <String>[];

    if (composition['rule_of_thirds']! > 0.7) {
      descriptions.add('with perfect composition');
    }
    if (composition['symmetry']! > 0.8) {
      descriptions.add('capturing beautiful symmetry');
    }
    if (composition['leading_lines']! > 0.7) {
      descriptions.add('using strong leading lines');
    }
    if (composition['color_harmony']! > 0.8) {
      descriptions.add('with harmonious colors');
    }
    if (composition['subject_prominence']! > 0.8) {
      descriptions.add('focusing on the main subject');
    }

    return descriptions.isEmpty ? '' : 'while ${descriptions.first}';
  }

  static double _parseShutterSpeed(String shutterSpeed) {
    try {
      if (shutterSpeed.contains('/')) {
        final parts = shutterSpeed.split('/');
        return double.parse(parts[0]) / double.parse(parts[1]);
      }
      return double.parse(shutterSpeed);
    } catch (e) {
      return 0.0;
    }
  }
} 