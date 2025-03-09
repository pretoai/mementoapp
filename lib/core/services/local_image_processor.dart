import 'dart:io';
import 'dart:math';
import 'package:image/image.dart' as img;
import 'package:flutter_riverpod/flutter_riverpod.dart';

final localImageProcessorProvider =
    Provider<LocalImageProcessor>((ref) => LocalImageProcessor());

class ImageAnalysis {
  final List<String> detectedObjects;
  final List<String> detectedPeople;
  final String dominantMood;
  final Map<String, double> sceneAttributes;

  ImageAnalysis({
    required this.detectedObjects,
    required this.detectedPeople,
    required this.dominantMood,
    required this.sceneAttributes,
  });

  Map<String, dynamic> toJson() => {
        'objects': detectedObjects,
        'people': detectedPeople,
        'mood': dominantMood,
        'sceneAttributes': sceneAttributes,
      };
}

class LocalImageProcessor {
  bool _isInitialized = false;

  Future<void> initialize() async {
    if (_isInitialized) return;
    _isInitialized = true;
  }

  Future<ImageAnalysis> processImage(String imagePath) async {
    if (!_isInitialized) await initialize();

    final imageFile = File(imagePath);
    final image = img.decodeImage(await imageFile.readAsBytes())!;

    // Basic image analysis using color and brightness
    final analysis = _analyzeImageBasics(image);

    return ImageAnalysis(
      detectedObjects: analysis.$1,
      detectedPeople: analysis.$2,
      dominantMood: analysis.$3,
      sceneAttributes: analysis.$4,
    );
  }

  (List<String>, List<String>, String, Map<String, double>) _analyzeImageBasics(
      img.Image image) {
    // Calculate average brightness and dominant colors
    var totalBrightness = 0.0;
    var colorCounts = <int, int>{};

    for (var y = 0; y < image.height; y++) {
      for (var x = 0; x < image.width; x++) {
        final pixel = image.getPixel(x, y);
        final brightness = (pixel.r + pixel.g + pixel.b) / (3 * 255);
        totalBrightness += brightness;

        // Simplify color to reduce noise (cast to int for bitwise operations)
        final r = pixel.r.toInt();
        final g = pixel.g.toInt();
        final b = pixel.b.toInt();
        final simplifiedColor = (r & 0xC0) << 16 | (g & 0xC0) << 8 | (b & 0xC0);
        colorCounts[simplifiedColor] = (colorCounts[simplifiedColor] ?? 0) + 1;
      }
    }

    final avgBrightness = totalBrightness / (image.width * image.height);

    // Determine if it's likely a day or night scene
    final isDay = avgBrightness > 0.5;

    // Get dominant colors
    final sortedColors = colorCounts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    // Analyze scene based on color distribution
    final hasGreen =
        sortedColors.any((e) => ((e.key >> 8) & 0xFF) > ((e.key >> 16) & 0xFF));
    final hasBlue = sortedColors.any((e) =>
        (e.key & 0xFF) > (((e.key >> 16) & 0xFF) + ((e.key >> 8) & 0xFF)) ~/ 2);

    // Generate scene attributes
    final sceneAttributes = <String, double>{
      'indoor': hasBlue ? 0.3 : 0.7,
      'outdoor': hasBlue ? 0.7 : 0.3,
      'day': isDay ? 0.8 : 0.2,
      'night': isDay ? 0.2 : 0.8,
      'urban': hasBlue ? 0.6 : 0.4,
      'nature': hasGreen ? 0.7 : 0.3,
    };

    // Infer basic objects based on color analysis
    final objects = <String>[];
    if (hasGreen) objects.add('vegetation');
    if (hasBlue) objects.add('sky');
    if (avgBrightness < 0.3) objects.add('dark scene');
    if (avgBrightness > 0.7) objects.add('bright scene');

    // For this simplified version, we'll skip actual face detection
    final people = <String>[];

    // Infer mood from color and brightness
    String mood;
    if (avgBrightness > 0.7) {
      mood = 'happy';
    } else if (avgBrightness < 0.3) {
      mood = 'mysterious';
    } else if (hasGreen) {
      mood = 'peaceful';
    } else if (hasBlue) {
      mood = 'calm';
    } else {
      mood = 'neutral';
    }

    return (objects, people, mood, sceneAttributes);
  }
}
