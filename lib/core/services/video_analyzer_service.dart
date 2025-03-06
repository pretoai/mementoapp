// ignore_for_file: constant_identifier_names, avoid_print

import 'dart:io';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:video_compress/video_compress.dart';
import 'package:ffmpeg_kit_flutter/ffmpeg_kit.dart';
import '../models/media_metadata.dart';
import '../models/media_analysis.dart';
import '../utils/tf_object_detector.dart' as tf;

class VideoAnalyzerService {
  static const int FRAME_INTERVAL = 1000; // Extract frame every 1 second
  static const double SCENE_CHANGE_THRESHOLD = 0.3;
  static const double MOTION_THRESHOLD = 0.1;

  final tf.TFObjectDetector _objectDetector;

  VideoAnalyzerService({
    required tf.TFObjectDetector objectDetector,
  }) : _objectDetector = objectDetector;

  Future<MediaMetadata> extractMetadata(String videoPath) async {
    final file = File(videoPath);

    // Get video duration and other metadata using FFmpeg
    final session = await FFmpegKit.execute('-i "$videoPath" 2>&1');
    final output = await session.getOutput();

    final metadata = _parseFFmpegOutput(output ?? '');
    final dimensions = await _getVideoDimensions(videoPath);

    return MediaMetadata(
      dateTaken: metadata['creation_time'] as DateTime? ?? DateTime.now(),
      deviceMake: metadata['make'] as String?,
      deviceModel: metadata['model'] as String?,
      duration: metadata['duration'] as Duration?,
      fps: metadata['fps'] as double?,
      codec: metadata['codec'] as String?,
      bitrate: metadata['bitrate'] as int?,
      width: dimensions['width'] ?? 0,
      height: dimensions['height'] ?? 0,
      mimeType: _getMimeType(videoPath),
      fileSize: await file.length(),
    );
  }

  Future<MediaAnalysis> analyzeContent(String videoPath) async {
    final frames = await _extractKeyFrames(videoPath);
    final analysis = await _analyzeFrames(frames);

    // Clean up temporary frame files
    for (final frame in frames) {
      await File(frame).delete();
    }

    return analysis;
  }

  Future<List<String>> _extractKeyFrames(String videoPath) async {
    final tempDir = await getTemporaryDirectory();
    final frames = <String>[];
    final duration = await _getVideoDuration(videoPath);

    var currentPosition = 0;
    while (currentPosition < duration.inMilliseconds) {
      final thumbnailFile = await VideoCompress.getFileThumbnail(
        videoPath,
        quality: 50,
        position: currentPosition,
      );

      if (thumbnailFile != null) {
        final targetPath = '${tempDir.path}/frame_$currentPosition.jpg';
        await thumbnailFile.copy(targetPath);
        frames.add(targetPath);
        await thumbnailFile.delete(); // Clean up the original thumbnail
      }

      currentPosition += FRAME_INTERVAL;
    }

    return frames;
  }

  Future<MediaAnalysis> _analyzeFrames(List<String> framePaths) async {
    final allObjects = <DetectedObject>[];
    final allFaces = <DetectedFace>[];
    final keyMoments = <TimelineMarker>[];
    var totalActionLevel = 0.0;

    for (var i = 0; i < framePaths.length; i++) {
      final framePath = framePaths[i];
      final timestamp = Duration(milliseconds: i * FRAME_INTERVAL);

      // Detect objects and faces in frame
      final objects = await _objectDetector.detectObjects(framePath);
      final faces = await _objectDetector.detectFaces(framePath);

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

      allObjects.addAll(detectedObjects);
      allFaces.addAll(detectedFaces);

      // Detect scene changes
      if (i > 0) {
        final prevFrame = File(framePaths[i - 1]).readAsBytesSync();
        final currentFrame = File(framePath).readAsBytesSync();
        final diff = _calculateFrameDifference(prevFrame, currentFrame);

        if (diff > SCENE_CHANGE_THRESHOLD) {
          keyMoments.add(TimelineMarker(
            timestamp: timestamp,
            description: 'Scene change detected',
            type: 'scene_change',
            significance: diff,
          ));
        }
      }

      // Calculate action level for this frame
      final frameActionLevel = _calculateActionLevel(detectedObjects);
      totalActionLevel += frameActionLevel;

      // Add significant moments
      if (_isSignificantMoment(detectedObjects, detectedFaces)) {
        keyMoments.add(TimelineMarker(
          timestamp: timestamp,
          description: 'Significant moment detected',
          type: 'highlight',
          significance: 0.8,
        ));
      }
    }

    // Analyze audio using FFmpeg
    final audioTypes = await _analyzeAudio(framePaths[0]);

    // Calculate average action level
    final avgActionLevel = totalActionLevel / framePaths.length;

    // Determine scene type and tags from all detected objects
    final sceneInfo = _analyzeScene(allObjects);

    return MediaAnalysis(
      sceneType: sceneInfo['type'] as String,
      tags: List<String>.from(sceneInfo['tags'] as List),
      objects: allObjects,
      faces: allFaces,
      compositionScore: 0.8, // Placeholder
      exposureScore: 0.8, // Placeholder
      sharpnessScore: 0.8, // Placeholder
      lightingCondition: 'mixed',
      dominantMood: _inferMood(allObjects, allFaces),
      actionLevel: avgActionLevel,
      isSignificantMoment: keyMoments.isNotEmpty,
      audioTypes: audioTypes,
      detectedActions: _inferActions(allObjects),
      keyMoments: keyMoments,
    );
  }

  Map<String, dynamic> _parseFFmpegOutput(String output) {
    final metadata = <String, dynamic>{};

    // Extract duration
    final durationMatch = RegExp(r'Duration: (\d{2}):(\d{2}):(\d{2})\.(\d{2})')
        .firstMatch(output);
    if (durationMatch != null) {
      final hours = int.parse(durationMatch.group(1)!);
      final minutes = int.parse(durationMatch.group(2)!);
      final seconds = int.parse(durationMatch.group(3)!);
      final milliseconds = int.parse(durationMatch.group(4)!) * 10;

      metadata['duration'] = Duration(
        hours: hours,
        minutes: minutes,
        seconds: seconds,
        milliseconds: milliseconds,
      );
    }

    // Extract creation time
    final creationMatch =
        RegExp(r'creation_time\s*:\s*(.+)').firstMatch(output);
    if (creationMatch != null) {
      try {
        metadata['creation_time'] = DateTime.parse(creationMatch.group(1)!);
      } catch (e) {
        print('Error parsing creation time: $e');
      }
    }

    // Extract codec
    final codecMatch = RegExp(r'Video: (\w+)').firstMatch(output);
    if (codecMatch != null) {
      metadata['codec'] = codecMatch.group(1);
    }

    // Extract fps
    final fpsMatch = RegExp(r'(\d+(?:\.\d+)?)\s*fps').firstMatch(output);
    if (fpsMatch != null) {
      metadata['fps'] = double.parse(fpsMatch.group(1)!);
    }

    // Extract bitrate
    final bitrateMatch = RegExp(r'(\d+)\s*kb/s').firstMatch(output);
    if (bitrateMatch != null) {
      metadata['bitrate'] =
          int.parse(bitrateMatch.group(1)!) * 1000; // Convert to bps
    }

    return metadata;
  }

  Future<Map<String, int>> _getVideoDimensions(String videoPath) async {
    final session = await FFmpegKit.execute(
        '-i "$videoPath" 2>&1 | grep -oP "\\d{2,}x\\d{2,}"');
    final output = await session.getOutput();

    if (output != null) {
      final dimensions = output.trim().split('x');
      if (dimensions.length == 2) {
        return {
          'width': int.parse(dimensions[0]),
          'height': int.parse(dimensions[1]),
        };
      }
    }

    return {'width': 0, 'height': 0};
  }

  Future<Duration> _getVideoDuration(String videoPath) async {
    final session =
        await FFmpegKit.execute('-i "$videoPath" 2>&1 | grep "Duration"');
    final output = await session.getOutput();

    if (output != null) {
      final match = RegExp(r'Duration: (\d{2}):(\d{2}):(\d{2})\.(\d{2})')
          .firstMatch(output);
      if (match != null) {
        return Duration(
          hours: int.parse(match.group(1)!),
          minutes: int.parse(match.group(2)!),
          seconds: int.parse(match.group(3)!),
          milliseconds: int.parse(match.group(4)!) * 10,
        );
      }
    }

    return Duration.zero;
  }

  double _calculateFrameDifference(List<int> frame1, List<int> frame2) {
    if (frame1.length != frame2.length) return 1.0;

    var diffSum = 0;
    for (var i = 0; i < frame1.length; i++) {
      diffSum += (frame1[i] - frame2[i]).abs();
    }

    return diffSum / (frame1.length * 255); // Normalize to 0-1
  }

  Future<List<String>> _analyzeAudio(String videoPath) async {
    final audioTypes = <String>[];

    // Extract audio features using FFmpeg
    final session = await FFmpegKit.execute(
        '-i "$videoPath" -af "silencedetect=n=-50dB:d=0.5" -f null - 2>&1');
    final output = await session.getOutput();

    if (output != null) {
      if (!output.contains('silence_start')) {
        audioTypes.add('continuous_sound');
      }
      if (output.contains('Hz')) {
        audioTypes.add('music');
      }
      // More sophisticated audio analysis could be added here
    }

    return audioTypes;
  }

  List<String> _inferActions(List<DetectedObject> objects) {
    final actions = <String>{};
    final objectLabels = objects.map((obj) => obj.label).toSet();

    // Infer actions based on combinations of objects
    if (objectLabels.contains('person')) {
      if (objectLabels.contains('bicycle')) actions.add('cycling');
      if (objectLabels.contains('surfboard')) actions.add('surfing');
      if (objectLabels.contains('tennis racket')) actions.add('playing tennis');
      // Add more action inferences
    }

    return actions.toList();
  }

  String _getMimeType(String filePath) {
    final ext = path.extension(filePath).toLowerCase();
    switch (ext) {
      case '.mp4':
        return 'video/mp4';
      case '.mov':
        return 'video/quicktime';
      case '.avi':
        return 'video/x-msvideo';
      case '.wmv':
        return 'video/x-ms-wmv';
      case '.flv':
        return 'video/x-flv';
      case '.webm':
        return 'video/webm';
      default:
        return 'application/octet-stream';
    }
  }

  Map<String, dynamic> _analyzeScene(List<DetectedObject> objects) {
    final objectLabels = objects.map((obj) => obj.label).toSet();
    final tags = <String>{};
    String sceneType = 'unknown';

    // Add all unique object labels as tags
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

  double _calculateActionLevel(List<DetectedObject> objects) {
    // Calculate action level based on number and types of objects
    var actionScore = 0.0;

    for (final obj in objects) {
      switch (obj.label) {
        case 'person':
          actionScore += 0.3;
          break;
        case 'car':
        case 'bicycle':
        case 'motorcycle':
          actionScore += 0.2;
          break;
        case 'ball':
        case 'sports ball':
          actionScore += 0.1;
          break;
      }
    }

    return actionScore.clamp(0.0, 1.0);
  }

  String _inferMood(List<DetectedObject> objects, List<DetectedFace> faces) {
    if (faces.isEmpty) {
      // Infer mood from scene content
      final objectLabels = objects.map((obj) => obj.label).toSet();

      if (objectLabels.contains('party') ||
          objectLabels.contains('cake') ||
          objectLabels.contains('balloon')) {
        return 'celebratory';
      } else if (objectLabels.contains('beach') ||
          objectLabels.contains('sun') ||
          objectLabels.contains('palm tree')) {
        return 'relaxed';
      } else if (objectLabels.contains('sports') ||
          objectLabels.contains('ball') ||
          objectLabels.contains('tennis racket')) {
        return 'energetic';
      }

      return 'neutral';
    } else {
      // TODO: Implement mood detection from faces when available
      return 'neutral';
    }
  }

  bool _isSignificantMoment(
      List<DetectedObject> objects, List<DetectedFace> faces) {
    // Consider it significant if there are people or interesting objects
    return faces.isNotEmpty || objects.length > 3;
  }
}
