import 'dart:io';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

final textToSpeechServiceProvider =
    Provider<TextToSpeechService>((ref) => TextToSpeechService());

class TextToSpeechService {
  final FlutterTts _flutterTts = FlutterTts();
  bool _isInitialized = false;

  Future<void> _initialize() async {
    if (_isInitialized) return;

    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.5); // Slower speed for clearer narration
    await _flutterTts.setVolume(1.0);
    await _flutterTts.setPitch(1.0);

    _isInitialized = true;
  }

  Future<void> generateSpeech({
    required String text,
    required String outputPath,
  }) async {
    try {
      await _initialize();

      // Set output to file
      if (Platform.isAndroid) {
        await _flutterTts.synthesizeToFile(text, outputPath);
      } else if (Platform.isIOS) {
        // iOS requires a different approach since it doesn't support direct file output
        final tempDir = await getTemporaryDirectory();
        final tempPath = '${tempDir.path}/temp_speech.wav';

        await _flutterTts.synthesizeToFile(text, tempPath);

        // Convert WAV to MP3 using FFmpeg
        final process = await Process.run('ffmpeg', [
          '-i',
          tempPath,
          '-c:a',
          'libmp3lame',
          '-q:a',
          '2',
          outputPath,
        ]);

        if (process.exitCode != 0) {
          throw Exception('Failed to convert audio format: ${process.stderr}');
        }

        // Clean up temporary file
        await File(tempPath).delete();
      }
    } catch (e) {
      print('Error generating speech: $e');
      rethrow;
    }
  }

  Future<void> dispose() async {
    await _flutterTts.stop();
  }
}
