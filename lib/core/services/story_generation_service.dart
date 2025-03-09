import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../config/env.dart';
import '../../data/models/photo_metadata.dart';

final storyGenerationServiceProvider = Provider<StoryGenerationService>(
  (ref) => StoryGenerationService(),
);

class RateLimiter {
  final int maxRequests;
  final Duration window;
  final Queue<DateTime> requests = Queue<DateTime>();

  RateLimiter({
    this.maxRequests = 10,
    this.window = const Duration(minutes: 1),
  });

  bool canMakeRequest() {
    final now = DateTime.now();
    while (requests.isNotEmpty && now.difference(requests.first) > window) {
      requests.removeFirst();
    }
    return requests.length < maxRequests;
  }

  void addRequest() {
    requests.add(DateTime.now());
  }
}

class StoryGenerationService {
  final RateLimiter _rateLimiter = RateLimiter();
  final _retryDelays = [2, 5, 10, 30]; // Seconds
  final Queue<StoryBatch> _pendingBatches = Queue<StoryBatch>();
  Timer? _processingTimer;
  bool _isProcessing = false;
  final String _baseUrl = 'https://integrate.api.nvidia.com';
  final String _apiKey = Env.deepseekApiKey;

  StoryGenerationService() {
    _startProcessingQueue();
  }

  void _startProcessingQueue() {
    _processingTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      _processQueue();
    });
  }

  Future<void> _processQueue() async {
    if (_isProcessing || _pendingBatches.isEmpty) return;
    _isProcessing = true;

    try {
      final connectivity = await Connectivity().checkConnectivity();
      if ([ConnectivityResult.none].contains(connectivity)) {
        _isProcessing = false;
        return;
      }

      final batch = _pendingBatches.first;
      final result = await _generateStory(batch);

      if (result != null) {
        await _saveBatchLocally(batch.copyWith(
          isProcessed: true,
          generatedStory: result,
        ));
        _pendingBatches.removeFirst();
      }
    } catch (e) {
      print('Error processing queue: $e');
    } finally {
      _isProcessing = false;
    }
  }

  Future<String?> _generateStory(StoryBatch batch) async {
    if (!_rateLimiter.canMakeRequest()) {
      return null;
    }

    final prompt = _createPrompt(batch);

    for (var i = 0; i < _retryDelays.length; i++) {
      try {
        final response = await http.post(
          Uri.parse('$_baseUrl/chat/completions'),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $_apiKey',
          },
          body: jsonEncode({
            'model': 'deepseek-chat',
            'messages': [
              {
                'role': 'system',
                'content':
                    '''You are an AI assistant that creates compelling travel stories from photo metadata. 
                Given a batch of photo analyses, create a cohesive narrative that captures the journey.
                Focus on creating an engaging, personal story that connects the scenes, people, and emotions detected.
                Use environmental details (time, weather, location) to add atmosphere to the narrative.
                
                Return a JSON object with:
                {
                  "title": "Engaging title for the story",
                  "narrative": "The full story text",
                  "summary": "A brief 2-3 sentence summary",
                  "keywords": ["relevant", "keywords"],
                  "suggestedHashtags": ["#relevant", "#hashtags"]
                }'''
              },
              {'role': 'user', 'content': prompt}
            ],
            'temperature': 0.7,
            'max_tokens': 1000,
            'top_p': 0.8,
          }),
        );

        if (response.statusCode != 200) {
          print('API Error: ${response.statusCode} - ${response.body}');
          throw Exception('Failed to generate story: ${response.statusCode}');
        }

        final Map<String, dynamic> jsonResponse = jsonDecode(response.body);
        final content = jsonResponse['choices'][0]['message']['content'];
        _rateLimiter.addRequest();
        return content;
      } catch (e) {
        print('Error generating story: $e');
        if (i == _retryDelays.length - 1) {
          return _generateFallbackStory(batch);
        }
        await Future.delayed(Duration(seconds: _retryDelays[i]));
      }
    }
    return null;
  }

  String _createPrompt(StoryBatch batch) {
    final timeRange = _getTimeRange(batch.photos);
    final locations = _extractLocations(batch.photos);
    final dominantScenes = _extractDominantScenes(batch.photos);
    final peopleCount = _countUniquePeople(batch.photos);
    final overallMood = _determineOverallMood(batch.photos);

    return json.encode({
      'metadata': {
        'timeRange': timeRange,
        'locations': locations,
        'dominantScenes': dominantScenes,
        'peopleCount': peopleCount,
        'overallMood': overallMood,
      },
      'photos': batch.photos
          .map((p) => {
                'timestamp': p.timestamp.toIso8601String(),
                'objects': p.detectedObjects,
                'people': p.people,
                'mood': p.dominantMood,
                'scene': p.sceneAttributes,
                'location': p.location,
                'weather': p.weatherData,
              })
          .toList(),
    });
  }

  Map<String, String> _getTimeRange(List<PhotoMetadata> photos) {
    final dates = photos.map((p) => p.timestamp).toList()..sort();
    return {
      'start': dates.first.toIso8601String(),
      'end': dates.last.toIso8601String(),
    };
  }

  List<String> _extractLocations(List<PhotoMetadata> photos) {
    return photos
        .where((p) => p.location != null)
        .map((p) => p.location!)
        .toSet()
        .toList();
  }

  Map<String, double> _extractDominantScenes(List<PhotoMetadata> photos) {
    final scenes = <String, double>{};
    for (var photo in photos) {
      for (var entry in photo.sceneAttributes.entries) {
        scenes[entry.key] = (scenes[entry.key] ?? 0) + entry.value;
      }
    }
    // Normalize
    final total = scenes.values.reduce((a, b) => a + b);
    return scenes.map((k, v) => MapEntry(k, v / total));
  }

  int _countUniquePeople(List<PhotoMetadata> photos) {
    return photos.expand((p) => p.people).toSet().length;
  }

  String _determineOverallMood(List<PhotoMetadata> photos) {
    final moodCounts = <String, int>{};
    for (var photo in photos) {
      moodCounts[photo.dominantMood] =
          (moodCounts[photo.dominantMood] ?? 0) + 1;
    }
    return moodCounts.entries.reduce((a, b) => a.value > b.value ? a : b).key;
  }

  String _generateFallbackStory(StoryBatch batch) {
    final timeRange = _getTimeRange(batch.photos);
    final locations = _extractLocations(batch.photos);
    final mood = _determineOverallMood(batch.photos);

    return json.encode({
      'title': 'A ${mood.toLowerCase()} journey',
      'narrative':
          'On ${timeRange['start']}, a journey began ${locations.isNotEmpty ? 'in ${locations.first}' : ''}. '
              'Through ${batch.photos.length} moments captured in time, '
              'we experienced ${mood.toLowerCase()} memories that will last a lifetime.',
      'summary':
          'A collection of ${batch.photos.length} moments capturing a ${mood.toLowerCase()} journey.',
      'keywords': ['journey', mood.toLowerCase(), 'memories'],
      'suggestedHashtags': ['#journey', '#memories', '#${mood.toLowerCase()}'],
    });
  }

  Future<void> _saveBatchLocally(StoryBatch batch) async {
    final prefs = await SharedPreferences.getInstance();
    final key = 'story_batch_${batch.batchId}';
    await prefs.setString(key, json.encode(batch.toJson()));
  }

  Future<void> queueStoryGeneration(StoryBatch batch) async {
    await _saveBatchLocally(batch);
    _pendingBatches.addLast(batch);
    _processQueue();
  }

  Future<StoryBatch?> getLocalStory(String batchId) async {
    final prefs = await SharedPreferences.getInstance();
    final key = 'story_batch_$batchId';
    final data = prefs.getString(key);
    if (data == null) return null;
    return StoryBatch.fromJson(json.decode(data));
  }

  void dispose() {
    _processingTimer?.cancel();
  }
}
