// ignore_for_file: constant_identifier_names, avoid_print

import 'dart:io';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;

class TFObjectDetector {
  static const int INPUT_SIZE = 300;
  static const List<String> OBJECT_LABELS = [
    'person', 'bicycle', 'car', 'motorcycle', 'airplane', 'bus', 'train', 'truck',
    'boat', 'traffic light', 'fire hydrant', 'stop sign', 'parking meter', 'bench',
    'bird', 'cat', 'dog', 'horse', 'sheep', 'cow', 'elephant', 'bear', 'zebra',
    'giraffe', 'backpack', 'umbrella', 'handbag', 'tie', 'suitcase', 'frisbee',
    'skis', 'snowboard', 'sports ball', 'kite', 'baseball bat', 'baseball glove',
    'skateboard', 'surfboard', 'tennis racket', 'bottle', 'wine glass', 'cup',
    'fork', 'knife', 'spoon', 'bowl', 'banana', 'apple', 'sandwich', 'orange',
    'broccoli', 'carrot', 'hot dog', 'pizza', 'donut', 'cake', 'chair', 'couch',
    'potted plant', 'bed', 'dining table', 'toilet', 'tv', 'laptop', 'mouse',
    'remote', 'keyboard', 'cell phone', 'microwave', 'oven', 'toaster', 'sink',
    'refrigerator', 'book', 'clock', 'vase', 'scissors', 'teddy bear', 'hair drier',
    'toothbrush'
  ];

  late final Interpreter _objectDetector;
  late final Interpreter _faceDetector;
  bool _isInitialized = false;

  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      _objectDetector = await Interpreter.fromAsset(
        'assets/models/ssd_mobilenet.tflite',
        options: InterpreterOptions()..threads = 4,
      );

      _faceDetector = await Interpreter.fromAsset(
        'assets/models/face_detection.tflite',
        options: InterpreterOptions()..threads = 4,
      );
      
      _isInitialized = true;
    } catch (error) {
      print('Error initializing TensorFlow Lite detectors: $error');
      rethrow;
    }
  }

  Future<List<Detection>> detectObjects(String imagePath) async {
    if (!_isInitialized) {
      await initialize();
    }

    final imageData = await _loadAndProcessImage(imagePath);
    final detections = await _runObjectDetection(imageData);
    return detections;
  }

  Future<List<Detection>> detectFaces(String imagePath) async {
    if (!_isInitialized) {
      await initialize();
    }

    final imageData = await _loadAndProcessImage(imagePath);
    final detections = await _runFaceDetection(imageData);
    return detections;
  }

  Future<List<double>> _loadAndProcessImage(String imagePath) async {
    final imageFile = File(imagePath);
    final imageBytes = await imageFile.readAsBytes();
    final image = img.decodeImage(imageBytes);
    
    if (image == null) {
      throw Exception('Failed to decode image');
    }

    final resized = img.copyResize(
      image,
      width: INPUT_SIZE,
      height: INPUT_SIZE,
    );

    var input = List<double>.filled(1 * INPUT_SIZE * INPUT_SIZE * 3, 0);
    var pixelIndex = 0;
    
    for (var y = 0; y < INPUT_SIZE; y++) {
      for (var x = 0; x < INPUT_SIZE; x++) {
        final pixel = resized.getPixel(x, y);
        input[pixelIndex] = (pixel.r - 127.5) / 127.5;
        input[pixelIndex + 1] = (pixel.g - 127.5) / 127.5;
        input[pixelIndex + 2] = (pixel.b - 127.5) / 127.5;
        pixelIndex += 3;
      }
    }

    return input;
  }

  Future<List<Detection>> _runObjectDetection(List<double> imageData) async {
    final outputShapes = [
      [1, 10, 4],      // Bounding boxes
      [1, 10],         // Classes
      [1, 10],         // Scores
      [1],             // Number of detections
    ];

    final outputBuffers = outputShapes.map((shape) {
      return List<double>.filled(shape.reduce((a, b) => a * b), 0);
    }).toList();

    final inputs = [imageData.reshape([1, INPUT_SIZE, INPUT_SIZE, 3])];
    final outputs = {
      0: outputBuffers[0],
      1: outputBuffers[1],
      2: outputBuffers[2],
      3: outputBuffers[3],
    };

    _objectDetector.runForMultipleInputs(inputs, outputs);

    final boxes = outputs[0] as List<double>;
    final classes = outputs[1] as List<double>;
    final scores = outputs[2] as List<double>;
    final numDetections = (outputs[3] as List<double>)[0].toInt();

    final detections = <Detection>[];
    for (var i = 0; i < numDetections; i++) {
      if (scores[i] >= 0.5) {  // Confidence threshold
        final detection = Detection(
          label: OBJECT_LABELS[classes[i].toInt()],
          confidence: scores[i],
          boundingBox: BoundingBox(
            left: boxes[i * 4] * INPUT_SIZE,
            top: boxes[i * 4 + 1] * INPUT_SIZE,
            right: boxes[i * 4 + 2] * INPUT_SIZE,
            bottom: boxes[i * 4 + 3] * INPUT_SIZE,
          ),
        );
        detections.add(detection);
      }
    }

    return detections;
  }

  Future<List<Detection>> _runFaceDetection(List<double> imageData) async {
    final outputShapes = [
      [1, 10, 4],      // Bounding boxes
      [1, 10],         // Scores
      [1],             // Number of detections
    ];

    final outputBuffers = outputShapes.map((shape) {
      return List<double>.filled(shape.reduce((a, b) => a * b), 0);
    }).toList();

    final inputs = [imageData.reshape([1, INPUT_SIZE, INPUT_SIZE, 3])];
    final outputs = {
      0: outputBuffers[0],
      1: outputBuffers[1],
      2: outputBuffers[2],
    };

    _faceDetector.runForMultipleInputs(inputs, outputs);

    final boxes = outputs[0] as List<double>;
    final scores = outputs[1] as List<double>;
    final numDetections = (outputs[2] as List<double>)[0].toInt();

    final detections = <Detection>[];
    for (var i = 0; i < numDetections; i++) {
      if (scores[i] >= 0.5) {  // Confidence threshold
        final detection = Detection(
          label: 'face',
          confidence: scores[i],
          boundingBox: BoundingBox(
            left: boxes[i * 4] * INPUT_SIZE,
            top: boxes[i * 4 + 1] * INPUT_SIZE,
            right: boxes[i * 4 + 2] * INPUT_SIZE,
            bottom: boxes[i * 4 + 3] * INPUT_SIZE,
          ),
        );
        detections.add(detection);
      }
    }

    return detections;
  }

  List<String> analyzeScene(List<Detection> detections) {
    final objectCounts = <String, int>{};
    for (final detection in detections) {
      objectCounts[detection.label] = (objectCounts[detection.label] ?? 0) + 1;
    }

    final descriptions = <String>[];
    
    // Analyze people
    final peopleCount = objectCounts['person'] ?? 0;
    if (peopleCount > 0) {
      descriptions.add('$peopleCount ${peopleCount == 1 ? 'person' : 'people'} in the scene');
    }

    // Analyze vehicles
    final vehicles = ['car', 'bicycle', 'motorcycle', 'bus', 'truck', 'boat'];
    final vehicleCount = vehicles.fold(0, (sum, type) => sum + (objectCounts[type] ?? 0));
    if (vehicleCount > 0) {
      descriptions.add('$vehicleCount ${vehicleCount == 1 ? 'vehicle' : 'vehicles'}');
    }

    // Analyze animals
    final animals = ['bird', 'cat', 'dog', 'horse', 'sheep', 'cow', 'elephant', 'bear', 'zebra', 'giraffe'];
    final animalCount = animals.fold(0, (sum, type) => sum + (objectCounts[type] ?? 0));
    if (animalCount > 0) {
      descriptions.add('$animalCount ${animalCount == 1 ? 'animal' : 'animals'}');
    }

    return descriptions;
  }
}

extension ListReshape on List<double> {
  List<double> reshape(List<int> shape) {
    assert(length == shape.reduce((a, b) => a * b));
    return this;
  }
}

class Detection {
  final String label;
  final double confidence;
  final BoundingBox boundingBox;

  Detection({
    required this.label,
    required this.confidence,
    required this.boundingBox,
  });
}

class BoundingBox {
  final double left;
  final double top;
  final double right;
  final double bottom;

  BoundingBox({
    required this.left,
    required this.top,
    required this.right,
    required this.bottom,
  });

  double get width => right - left;
  double get height => bottom - top;
  double get area => width * height;
} 