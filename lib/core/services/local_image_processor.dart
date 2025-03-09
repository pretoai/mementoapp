import 'dart:io';
import 'dart:math';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;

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

class DetectionResult {
  final String label;
  final double confidence;
  final List<double>? bbox;

  DetectionResult({
    required this.label,
    required this.confidence,
    this.bbox,
  });
}

class LocalImageProcessor {
  late final Interpreter _objectDetector;
  late final Interpreter _faceDetector;
  late final Interpreter _moodClassifier;
  late final List<String> _labels;
  late final List<String> _moodLabels;

  static const int inputSize = 224;
  static const int numResults = 10;

  bool _isInitialized = false;

  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      // Load models
      _objectDetector =
          await Interpreter.fromAsset('assets/models/mobilenet_v2.tflite');
      _faceDetector =
          await Interpreter.fromAsset('assets/models/face_detection.tflite');
      _moodClassifier =
          await Interpreter.fromAsset('assets/models/mood_classifier.tflite');

      // Load labels
      _labels = await _loadLabels('assets/models/labels.txt');
      _moodLabels = [
        'angry',
        'disgust',
        'fear',
        'happy',
        'sad',
        'surprise',
        'neutral'
      ];

      _isInitialized = true;
    } catch (e) {
      throw Exception('Failed to initialize models: $e');
    }
  }

  Future<List<String>> _loadLabels(String path) async {
    final labelData = await rootBundle.loadString(path);
    return labelData
        .split('\n')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();
  }

  Future<ImageAnalysis> processImage(String imagePath) async {
    if (!_isInitialized) await initialize();

    final imageFile = File(imagePath);
    final image = img.decodeImage(await imageFile.readAsBytes())!;
    final resizedImage =
        img.copyResize(image, width: inputSize, height: inputSize);

    // Process image for object detection
    final objectResults = await _detectObjects(resizedImage);

    // Process image for face detection and mood analysis
    final faces = await _detectFaces(resizedImage);
    final List<String> people = [];
    String dominantMood = 'neutral';

    if (faces.isNotEmpty) {
      for (var face in faces) {
        if (face.bbox != null) {
          final faceImage = _cropFace(resizedImage, face.bbox!);
          final mood = await _analyzeMood(faceImage);
          if (mood.confidence > 0.7) {
            dominantMood = mood.label;
          }
          people.add(
              'Person'); // We're not doing facial recognition, just detection
        }
      }
    }

    // Extract scene attributes based on detected objects
    final sceneAttributes = _extractSceneAttributes(objectResults);

    return ImageAnalysis(
      detectedObjects: objectResults.map((r) => r.label).toList(),
      detectedPeople: people,
      dominantMood: dominantMood,
      sceneAttributes: sceneAttributes,
    );
  }

  Future<List<DetectionResult>> _detectObjects(img.Image image) async {
    // Prepare input data
    final imageMatrix = List.generate(
      1,
      (index) => List.generate(
        inputSize,
        (index) => List.generate(
          inputSize,
          (index) => List.generate(3, (index) => 0.0),
        ),
      ),
    );

    // Normalize pixel values
    for (var y = 0; y < inputSize; y++) {
      for (var x = 0; x < inputSize; x++) {
        final pixel = image.getPixel(x, y);
        imageMatrix[0][y][x][0] = (pixel.r - 127.5) / 127.5;
        imageMatrix[0][y][x][1] = (pixel.g - 127.5) / 127.5;
        imageMatrix[0][y][x][2] = (pixel.b - 127.5) / 127.5;
      }
    }

    // Allocate output tensor
    final outputShape = _objectDetector.getOutputTensor(0).shape;
    final outputBuffer =
        List<double>.filled(outputShape.reduce((a, b) => a * b), 0);

    // Run inference
    _objectDetector.run(imageMatrix, outputBuffer);

    // Process results
    final List<DetectionResult> results = [];
    for (var i = 0; i < numResults && i < outputBuffer.length; i++) {
      final score = outputBuffer[i];
      if (score > 0.5) {
        // Confidence threshold
        results.add(DetectionResult(
          label: _labels[i],
          confidence: score,
        ));
      }
    }

    return results;
  }

  Future<List<DetectionResult>> _detectFaces(img.Image image) async {
    // Convert image to grayscale for face detection
    final grayImage = img.grayscale(image);

    // Prepare input tensor
    final input = List.generate(
      1,
      (index) => List.generate(
        inputSize,
        (index) => List.generate(
          inputSize,
          (index) => grayImage.getPixel(index, index).r / 255.0,
        ),
      ),
    );

    // Allocate output tensors for face detection
    // Output shape: [1, number_of_detections, 4] for bounding boxes
    // and [1, number_of_detections] for confidence scores
    final outputBoxes = List<List<List<double>>>.filled(
      1,
      List.filled(10, List.filled(4, 0.0)),
    );
    final outputScores = List<List<double>>.filled(
      1,
      List.filled(10, 0.0),
    );

    // Run face detection
    final outputs = {
      0: outputBoxes,
      1: outputScores,
    };
    _faceDetector.runForMultipleInputs([input], outputs);

    // Process results
    final List<DetectionResult> faces = [];
    for (var i = 0; i < outputScores[0].length; i++) {
      final score = outputScores[0][i];
      if (score > 0.5) {
        faces.add(DetectionResult(
          label: 'face',
          confidence: score,
          bbox: outputBoxes[0][i],
        ));
      }
    }

    return faces;
  }

  img.Image _cropFace(img.Image image, List<double> bbox) {
    final x = (bbox[0] * image.width).round();
    final y = (bbox[1] * image.height).round();
    final w = ((bbox[2] - bbox[0]) * image.width).round();
    final h = ((bbox[3] - bbox[1]) * image.height).round();

    return img.copyCrop(
      image,
      x: max(0, x),
      y: max(0, y),
      width: min(w, image.width - x),
      height: min(h, image.height - y),
    );
  }

  Future<DetectionResult> _analyzeMood(img.Image faceImage) async {
    // Resize face image to match mood classifier input size
    final resizedFace = img.copyResize(faceImage, width: 48, height: 48);

    // Convert to grayscale and normalize
    final grayFace = img.grayscale(resizedFace);
    final input = List.generate(
      1,
      (index) => List.generate(
        48,
        (y) => List.generate(
          48,
          (x) => grayFace.getPixel(x, y).r / 255.0,
        ),
      ),
    );

    // Run mood classification
    final output = List<double>.filled(_moodLabels.length, 0);
    _moodClassifier.run(input, output);

    // Find the mood with highest confidence
    var maxIdx = 0;
    var maxVal = output[0];
    for (var i = 1; i < output.length; i++) {
      if (output[i] > maxVal) {
        maxIdx = i;
        maxVal = output[i];
      }
    }

    return DetectionResult(
      label: _moodLabels[maxIdx],
      confidence: maxVal,
    );
  }

  Map<String, double> _extractSceneAttributes(List<DetectionResult> objects) {
    final attributes = <String, double>{
      'indoor': 0.0,
      'outdoor': 0.0,
      'day': 0.0,
      'night': 0.0,
      'urban': 0.0,
      'nature': 0.0,
    };

    // Define keywords for each attribute
    final attributeKeywords = {
      'indoor': [
        'room',
        'furniture',
        'wall',
        'ceiling',
        'floor',
        'table',
        'chair'
      ],
      'outdoor': ['sky', 'tree', 'building', 'street', 'road', 'grass'],
      'urban': ['building', 'car', 'street', 'road', 'traffic'],
      'nature': ['tree', 'flower', 'grass', 'mountain', 'beach', 'ocean'],
    };

    // Calculate scene attributes based on detected objects
    for (final obj in objects) {
      final label = obj.label.toLowerCase();
      final confidence = obj.confidence;

      // Update attributes based on object labels
      for (final entry in attributeKeywords.entries) {
        if (entry.value.any((keyword) => label.contains(keyword))) {
          attributes[entry.key] = max(attributes[entry.key]!, confidence);
        }
      }

      // Infer day/night from specific objects or lighting
      if (label.contains('sun') || label.contains('daylight')) {
        attributes['day'] = max(attributes['day']!, confidence);
      } else if (label.contains('moon') || label.contains('night')) {
        attributes['night'] = max(attributes['night']!, confidence);
      }
    }

    // Ensure indoor/outdoor and day/night are complementary
    if (attributes['indoor']! < 0.3 && attributes['outdoor']! < 0.3) {
      attributes['indoor'] = 0.5;
      attributes['outdoor'] = 0.5;
    }
    if (attributes['day']! < 0.3 && attributes['night']! < 0.3) {
      attributes['day'] = 0.7; // Default to day if no strong indicators
      attributes['night'] = 0.3;
    }

    return attributes;
  }
}
