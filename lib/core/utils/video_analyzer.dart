// ignore_for_file: constant_identifier_names

import 'dart:io';
import 'dart:math' as math;
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';
import 'package:ffmpeg_kit_flutter/ffmpeg_kit.dart' show FFmpegKit;
import 'package:video_compress/video_compress.dart';

class VideoAnalyzer {
  static const int SAMPLE_INTERVAL = 500; // milliseconds
  static const double MOTION_THRESHOLD = 0.1;
  static const double SCENE_CHANGE_THRESHOLD = 0.3;

  Future<VideoAnalysis> analyzeVideo(String videoPath) async {
    final analysis = VideoAnalysis();
    final videoFile = File(videoPath);

    if (!await videoFile.exists()) {
      throw Exception('Video file not found');
    }

    // Get video duration using FFmpeg
    final durationResult = await FFmpegKit.execute(
        '-i "$videoPath" 2>&1 | grep "Duration" | cut -d " " -f 4 | sed s/,//');
    final durationStr = await durationResult.getOutput() ?? '00:00:00.0';
    final duration = _parseDuration(durationStr);
    if (duration == Duration.zero) {
      throw Exception('Failed to determine video duration');
    }

    var currentPosition = Duration.zero;
    final tempDir = await getTemporaryDirectory();
    img.Image? previousFrame;

    while (currentPosition <= duration) {
      try {
        // Extract frame at current position
        File? thumbnailFile;
        try {
          thumbnailFile = await VideoCompress.getFileThumbnail(
            videoPath,
            quality: 50,
            position: currentPosition.inMilliseconds,
          );
        } catch (e) {
          print('Error generating thumbnail: $e');
          continue;
        }

        if (thumbnailFile == null) {
          print(
              'Failed to generate thumbnail at ${currentPosition.inMilliseconds}ms');
          continue;
        }

        try {
          final frameBytes = await thumbnailFile.readAsBytes();
          final frame = img.decodeImage(frameBytes);

          // Clean up temp file regardless of success
          try {
            await thumbnailFile.delete();
          } catch (e) {
            print('Error deleting temp file: $e');
          }

          if (frame != null) {
            if (previousFrame != null) {
              final motionScore = _detectMotion(previousFrame, frame);
              final sceneChangeScore = _detectSceneChange(previousFrame, frame);

              if (motionScore > MOTION_THRESHOLD) {
                analysis.motionSegments.add(MotionSegment(
                  startTime: currentPosition,
                  intensity: motionScore,
                ));
              }

              if (sceneChangeScore > SCENE_CHANGE_THRESHOLD) {
                analysis.sceneTransitions.add(SceneTransition(
                  timestamp: currentPosition,
                  intensity: sceneChangeScore,
                ));
              }
            }
            previousFrame = frame;
          }
        } catch (e) {
          print('Error processing frame file: $e');
        }
      } catch (e) {
        print(
            'Error extracting frame at ${currentPosition.inMilliseconds}ms: $e');
      }

      currentPosition += const Duration(milliseconds: SAMPLE_INTERVAL);
    }

    // Post-process to merge nearby motion segments
    _mergeMotionSegments(analysis.motionSegments);

    return analysis;
  }

  Duration _parseDuration(String durationStr) {
    // Parse FFmpeg duration format "HH:MM:SS.mm"
    final parts = durationStr.trim().split(':');
    if (parts.length != 3) return Duration.zero;

    final hours = int.tryParse(parts[0]) ?? 0;
    final minutes = int.tryParse(parts[1]) ?? 0;
    final seconds = double.tryParse(parts[2]) ?? 0.0;

    return Duration(
      hours: hours,
      minutes: minutes,
      milliseconds: (seconds * 1000).round(),
    );
  }

  double _detectMotion(img.Image frame1, img.Image frame2) {
    if (frame1.width != frame2.width || frame1.height != frame2.height) {
      return 0.0;
    }

    var diffSum = 0.0;
    final totalPixels = frame1.width * frame1.height;

    for (var y = 0; y < frame1.height; y++) {
      for (var x = 0; x < frame1.width; x++) {
        final pixel1 = frame1.getPixel(x, y);
        final pixel2 = frame2.getPixel(x, y);

        final rDiff = (pixel1.r - pixel2.r).abs() / 255.0;
        final gDiff = (pixel1.g - pixel2.g).abs() / 255.0;
        final bDiff = (pixel1.b - pixel2.b).abs() / 255.0;

        diffSum += (rDiff + gDiff + bDiff) / 3;
      }
    }

    return diffSum / totalPixels;
  }

  double _detectSceneChange(img.Image frame1, img.Image frame2) {
    if (frame1.width != frame2.width || frame1.height != frame2.height) {
      return 0.0;
    }

    // Calculate color histograms
    final hist1 = _calculateHistogram(frame1);
    final hist2 = _calculateHistogram(frame2);

    // Compare histograms using chi-square distance
    var distance = 0.0;
    for (var i = 0; i < hist1.length; i++) {
      final sum = hist1[i] + hist2[i];
      if (sum > 0) {
        final diff = hist1[i] - hist2[i];
        distance += (diff * diff) / sum;
      }
    }

    return math.min(1.0, distance / 2.0);
  }

  List<double> _calculateHistogram(img.Image frame) {
    final bins = List<double>.filled(64, 0); // 4x4x4 bins for RGB
    final totalPixels = frame.width * frame.height;

    for (var y = 0; y < frame.height; y++) {
      for (var x = 0; x < frame.width; x++) {
        final pixel = frame.getPixel(x, y);
        final r = pixel.r ~/ 64; // Integer division by 64 (same as >> 6)
        final g = pixel.g ~/ 64;
        final b = pixel.b ~/ 64;
        final binIndex = (r << 4) | (g << 2) | b;
        bins[binIndex] += 1.0 / totalPixels;
      }
    }

    return bins;
  }

  void _mergeMotionSegments(List<MotionSegment> segments) {
    if (segments.length < 2) return;

    segments.sort((a, b) => a.startTime.compareTo(b.startTime));

    final mergedSegments = <MotionSegment>[segments.first];

    for (var i = 1; i < segments.length; i++) {
      final current = segments[i];
      final previous = mergedSegments.last;

      final gap = current.startTime.inMilliseconds -
          (previous.startTime.inMilliseconds + SAMPLE_INTERVAL);

      if (gap <= SAMPLE_INTERVAL) {
        // Merge segments
        previous.intensity = math.max(previous.intensity, current.intensity);
      } else {
        mergedSegments.add(current);
      }
    }

    segments
      ..clear()
      ..addAll(mergedSegments);
  }

  String getMotionDescription(List<MotionSegment> segments) {
    if (segments.isEmpty) return 'static shot';

    final avgIntensity =
        segments.fold(0.0, (sum, seg) => sum + seg.intensity) / segments.length;

    if (avgIntensity > 0.5) {
      return 'fast-paced action';
    } else if (avgIntensity > 0.3) {
      return 'moderate movement';
    } else {
      return 'gentle motion';
    }
  }

  String getSceneTransitionDescription(List<SceneTransition> transitions) {
    if (transitions.isEmpty) return 'single continuous shot';

    final count = transitions.length;
    if (count > 10) {
      return 'multiple quick scene changes';
    } else if (count > 5) {
      return 'several scene transitions';
    } else {
      return '$count scene changes';
    }
  }
}

class VideoAnalysis {
  final List<MotionSegment> motionSegments;
  final List<SceneTransition> sceneTransitions;

  VideoAnalysis()
      : motionSegments = [],
        sceneTransitions = [];
}

class MotionSegment {
  final Duration startTime;
  double intensity;

  MotionSegment({
    required this.startTime,
    required this.intensity,
  });
}

class SceneTransition {
  final Duration timestamp;
  final double intensity;

  SceneTransition({
    required this.timestamp,
    required this.intensity,
  });
}
