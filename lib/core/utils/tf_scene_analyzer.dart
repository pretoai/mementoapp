import 'dart:io';
import 'dart:math' as math;
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;
import '../models/photo_metadata.dart';

class TFSceneAnalyzer {
  static const int inputSize = 224;
  static const List<String> sceneLabels = [
    'beach',
    'sunset',
    'mountain',
    'city',
    'forest',
    'indoor',
    'street',
    'architecture',
    'food',
    'people',
    'wildlife',
    'waterfall',
    'night',
    'snow',
    'desert'
  ];

  late final Interpreter _interpreter;
  bool _isInitialized = false;

  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      final options = InterpreterOptions()..threads = 4;

      _interpreter = await Interpreter.fromAsset(
        'assets/models/scene_classifier.tflite',
        options: options,
      );

      _isInitialized = true;
    } catch (error) {
      print('Error initializing TensorFlow Lite: $error');
      rethrow;
    }
  }

  Future<Map<String, double>> analyzeImage(String imagePath) async {
    if (!_isInitialized) {
      await initialize();
    }

    // Load and preprocess the image
    final imageFile = File(imagePath);
    final imageBytes = await imageFile.readAsBytes();
    final image = img.decodeImage(imageBytes);

    if (image == null) {
      throw Exception('Failed to decode image');
    }

    // Resize image to model input size
    final resized = img.copyResize(
      image,
      width: inputSize,
      height: inputSize,
    );

    // Convert to float32 array and normalize
    var input = List.filled(1 * inputSize * inputSize * 3, 0.0);
    var pixelIndex = 0;

    for (var y = 0; y < inputSize; y++) {
      for (var x = 0; x < inputSize; x++) {
        final pixel = resized.getPixel(x, y);
        input[pixelIndex] = (pixel.r / 255.0);
        input[pixelIndex + 1] = (pixel.g / 255.0);
        input[pixelIndex + 2] = (pixel.b / 255.0);
        pixelIndex += 3;
      }
    }

    // Reshape input
    final inputArray = [input];

    // Prepare output buffer
    final outputBuffer = List<List<double>>.filled(
      1,
      List<double>.filled(sceneLabels.length, 0),
    );

    // Run inference
    _interpreter.run(inputArray, outputBuffer);

    // Convert output to map of label -> confidence
    final results = <String, double>{};
    for (var i = 0; i < sceneLabels.length; i++) {
      results[sceneLabels[i]] = outputBuffer[0][i];
    }

    return results;
  }

  Future<Map<String, double>> analyzeComposition(String imagePath) async {
    if (!_isInitialized) {
      await initialize();
    }

    final imageFile = File(imagePath);
    final imageBytes = await imageFile.readAsBytes();
    final image = img.decodeImage(imageBytes);

    if (image == null) {
      throw Exception('Failed to decode image');
    }

    final scores = <String, double>{};

    // Analyze Rule of Thirds
    scores['rule_of_thirds'] = _analyzeRuleOfThirds(image);

    // Analyze Symmetry
    scores['symmetry'] = _analyzeSymmetry(image);

    // Analyze Leading Lines
    scores['leading_lines'] = _analyzeLeadingLines(image);

    // Analyze Color Harmony
    scores['color_harmony'] = _analyzeColorHarmony(image);

    // Analyze Subject Prominence
    scores['subject_prominence'] = _analyzeSubjectProminence(image);

    return scores;
  }

  double _analyzeRuleOfThirds(img.Image image) {
    // Divide image into 9 equal sections and analyze intensity distribution
    final width = image.width;
    final height = image.height;
    final thirdW = width ~/ 3;
    final thirdH = height ~/ 3;

    var intersectionPoints = [
      _getAverageIntensity(image, thirdW, thirdH),
      _getAverageIntensity(image, thirdW * 2, thirdH),
      _getAverageIntensity(image, thirdW, thirdH * 2),
      _getAverageIntensity(image, thirdW * 2, thirdH * 2),
    ];

    return intersectionPoints.reduce((a, b) => a + b) / 4;
  }

  double _analyzeSymmetry(img.Image image) {
    final width = image.width;
    final height = image.height;
    var symmetryScore = 0.0;

    // Vertical symmetry
    for (var y = 0; y < height; y++) {
      for (var x = 0; x < width ~/ 2; x++) {
        final pixel1 = image.getPixel(x, y);
        final pixel2 = image.getPixel(width - x - 1, y);
        symmetryScore += _comparePixels(pixel1, pixel2);
      }
    }

    return symmetryScore / (height * width ~/ 2);
  }

  double _analyzeLeadingLines(img.Image image) {
    // Simplified edge detection for leading lines
    var score = 0.0;
    final edges = _detectEdges(image);

    // Analyze edge directions and continuity
    for (var y = 1; y < image.height - 1; y++) {
      for (var x = 1; x < image.width - 1; x++) {
        if (edges[y][x] > 0.5) {
          score += _analyzeEdgeDirection(edges, x, y);
        }
      }
    }

    return score / (image.width * image.height);
  }

  double _analyzeEdgeDirection(List<List<double>> edges, int x, int y) {
    var directionScore = 0.0;
    final directions = [
      [-1, -1],
      [-1, 0],
      [-1, 1],
      [0, -1],
      [0, 1],
      [1, -1],
      [1, 0],
      [1, 1]
    ];

    // Check for continuous edges in each direction
    for (final dir in directions) {
      var continuity = 0;
      var nx = x;
      var ny = y;

      // Follow the edge in this direction
      for (var i = 0; i < 5; i++) {
        nx += dir[0];
        ny += dir[1];

        if (nx < 0 || nx >= edges[0].length || ny < 0 || ny >= edges.length) {
          break;
        }

        if (edges[ny][nx] > 0.3) {
          continuity++;
        } else {
          break;
        }
      }

      directionScore = math.max(directionScore, continuity / 5);
    }

    return directionScore;
  }

  double _analyzeColorHarmony(img.Image image) {
    final colors = <int, int>{};
    var totalPixels = image.width * image.height;

    // Count color frequencies
    for (var y = 0; y < image.height; y++) {
      for (var x = 0; x < image.width; x++) {
        final pixel = image.getPixel(x, y);
        colors[pixel.hashCode] = (colors[pixel.hashCode] ?? 0) + 1;
      }
    }

    // Calculate color distribution entropy
    var entropy = 0.0;
    for (var count in colors.values) {
      final p = count / totalPixels;
      entropy -= p * (p > 0 ? math.log(p) / math.log(2) : 0);
    }

    return entropy / 8; // Normalize to 0-1 range
  }

  double _analyzeSubjectProminence(img.Image image) {
    // Calculate focus/blur regions
    var centerWeight = 0.0;
    final centerX = image.width ~/ 2;
    final centerY = image.height ~/ 2;

    for (var y = 0; y < image.height; y++) {
      for (var x = 0; x < image.width; x++) {
        final distanceFromCenter =
            math.sqrt(math.pow(x - centerX, 2) + math.pow(y - centerY, 2));
        final pixel = image.getPixel(x, y);
        final intensity = (pixel.r + pixel.g + pixel.b) / 3;
        centerWeight +=
            intensity * (1 - distanceFromCenter / (image.width + image.height));
      }
    }

    return centerWeight / (image.width * image.height);
  }

  double _getAverageIntensity(img.Image image, int x, int y) {
    var sum = 0.0;
    final radius = 5;
    var count = 0;

    for (var dy = -radius; dy <= radius; dy++) {
      for (var dx = -radius; dx <= radius; dx++) {
        final px = x + dx;
        final py = y + dy;
        if (px >= 0 && px < image.width && py >= 0 && py < image.height) {
          final pixel = image.getPixel(px, py);
          sum += (pixel.r + pixel.g + pixel.b) / 3;
          count++;
        }
      }
    }

    return sum / (count * 255); // Normalize to 0-1
  }

  double _comparePixels(img.Pixel p1, img.Pixel p2) {
    final diff =
        ((p1.r - p2.r).abs() + (p1.g - p2.g).abs() + (p1.b - p2.b).abs()) / 3;
    return 1 - (diff / 255);
  }

  List<List<double>> _detectEdges(img.Image image) {
    final edges = List.generate(
      image.height,
      (_) => List.filled(image.width, 0.0),
    );

    for (var y = 1; y < image.height - 1; y++) {
      for (var x = 1; x < image.width - 1; x++) {
        final gx = _sobelX(image, x, y);
        final gy = _sobelY(image, x, y);
        edges[y][x] = math.sqrt(gx * gx + gy * gy) / 4;
      }
    }

    return edges;
  }

  double _sobelX(img.Image image, int x, int y) {
    return _getIntensity(image, x + 1, y - 1) +
        2 * _getIntensity(image, x + 1, y) +
        _getIntensity(image, x + 1, y + 1) -
        _getIntensity(image, x - 1, y - 1) -
        2 * _getIntensity(image, x - 1, y) -
        _getIntensity(image, x - 1, y + 1);
  }

  double _sobelY(img.Image image, int x, int y) {
    return _getIntensity(image, x - 1, y + 1) +
        2 * _getIntensity(image, x, y + 1) +
        _getIntensity(image, x + 1, y + 1) -
        _getIntensity(image, x - 1, y - 1) -
        2 * _getIntensity(image, x, y - 1) -
        _getIntensity(image, x + 1, y - 1);
  }

  double _getIntensity(img.Image image, int x, int y) {
    final pixel = image.getPixel(x, y);
    return (pixel.r + pixel.g + pixel.b) / (3 * 255);
  }
}
