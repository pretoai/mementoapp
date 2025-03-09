import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import '../config/env.dart';

final aiServiceProvider = Provider<AIService>((ref) => AIService());

class PhotoSequenceItem {
  final int index;
  final double duration;
  final String narrativeSegment;
  final String transition;

  PhotoSequenceItem({
    required this.index,
    required this.duration,
    required this.narrativeSegment,
    required this.transition,
  });

  factory PhotoSequenceItem.fromJson(Map<String, dynamic> json) {
    return PhotoSequenceItem(
      index: json['index'] as int,
      duration: (json['duration'] as num).toDouble(),
      narrativeSegment: json['narrativeSegment'] as String,
      transition: json['transition'] as String,
    );
  }
}

class StoryElements {
  final String title;
  final String location;
  final DateTime date;
  final List<String> people;
  final String narrative;
  final List<String> tags;
  final String mood;
  final List<PhotoSequenceItem> photoSequence;

  StoryElements({
    required this.title,
    required this.location,
    required this.date,
    required this.people,
    required this.narrative,
    required this.tags,
    required this.mood,
    required this.photoSequence,
  });

  factory StoryElements.fromJson(Map<String, dynamic> json) {
    return StoryElements(
      title: json['title'] ?? '',
      location: json['location'] ?? '',
      date: DateTime.tryParse(json['date'] ?? '') ?? DateTime.now(),
      people: List<String>.from(json['people'] ?? []),
      narrative: json['narrative'] ?? '',
      tags: List<String>.from(json['tags'] ?? []),
      mood: json['mood'] ?? '',
      photoSequence: (json['photoSequence'] as List?)
              ?.map((item) => PhotoSequenceItem.fromJson(item))
              .toList() ??
          [],
    );
  }
}

class AIService {
  final String _baseUrl = 'https://integrate.api.nvidia.com/v1';
  final String _apiKey = Env.deepseekApiKey;

  Future<StoryElements> generateStoryElements(
      List<Map<String, dynamic>> imageAnalyses) async {
    print('Generating story elements with API key: $_apiKey');
    if (!Env.hasDeepseekApiKey) {
      throw Exception('DeepSeek API key not configured');
    }
    final url = Uri.parse('$_baseUrl/chat/completions');
    print('URL: $url');

    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'model': 'deepseek-ai/deepseek-r1',
          'messages': [
            {
              'role': 'system',
              'content':
                  '''You are an AI assistant that creates compelling stories from image analysis data. 
              Given a list of image analyses (containing detected objects, people, moods, and scene attributes), 
              create a cohesive story that connects all the elements.
              
              Return a JSON object with:
              - title: A catchy title for the story
              - location: The most likely location based on scene attributes and objects
              - date: The estimated date (YYYY-MM-DD format) based on context
              - people: Array of unique people identified
              - narrative: A compelling story connecting all elements
              - tags: Array of relevant tags/keywords
              - mood: The overall mood/emotion of the story
              - photoSequence: Array of objects containing:
                  - index: original index of the photo (0-based)
                  - duration: how long to show this photo in seconds (float)
                  - narrativeSegment: the part of the narrative that corresponds to this photo
                  - transition: transition effect to next photo (fade/dissolve/none)

              The photoSequence should order the photos to best tell the story, with appropriate timing and transitions.
              Return ONLY the JSON object, no additional text.'''
            },
            {
              'role': 'user',
              'content': jsonEncode(imageAnalyses),
            }
          ],
          'temperature': 0.6,
          'max_tokens': 1000,
          'top_p': 0.7,
        }),
      );

      if (response.statusCode != 200) {
        print('API Error: ${response.statusCode} - ${response.body}');
        throw Exception(
            'Failed to generate story elements: ${response.statusCode}');
      }

      final Map<String, dynamic> jsonResponse = jsonDecode(response.body);

      // Extract the content from the NVIDIA API response format
      final choices = jsonResponse['choices'] as List;
      if (choices.isEmpty) {
        throw Exception('No response from AI model');
      }

      final message = choices[0]['message'];
      if (message == null) {
        throw Exception('Invalid response format');
      }

      final content = message['content'] as String;
      if (content.isEmpty) {
        throw Exception('Empty response from AI model');
      }

      // Extract JSON content from the response
      final jsonStartIndex = content.indexOf('{');
      final jsonEndIndex = content.lastIndexOf('}') + 1;

      if (jsonStartIndex == -1 || jsonEndIndex == -1) {
        throw Exception('No valid JSON found in response');
      }

      final jsonContent = content.substring(jsonStartIndex, jsonEndIndex);

      // Parse the story elements from the JSON content
      final Map<String, dynamic> storyElements;
      try {
        storyElements = jsonDecode(jsonContent);
      } catch (e) {
        print('Error parsing JSON content: $e');
        print('JSON content: $jsonContent');
        throw Exception('Failed to parse story elements JSON');
      }

      print('Generated story elements: $storyElements');

      return StoryElements.fromJson(storyElements);
    } catch (e) {
      print('Error generating story elements: $e');
      return StoryElements(
        title: 'My Story',
        location: 'Unknown Location',
        date: DateTime.now(),
        people: [],
        narrative: 'Failed to generate story elements. Please try again.',
        tags: [],
        mood: 'neutral',
        photoSequence: [],
      );
    }
  }

  Future<List<String>> analyzePhotos(List<String> photoUrls) async {
    if (!Env.hasDeepseekApiKey) {
      throw Exception('DeepSeek API key not configured');
    }

    try {
      return photoUrls;
    } catch (e) {
      return photoUrls;
    }
  }

  Future<StoryElements> extractStoryElements(List<String> imageUrls) async {
    // First analyze the photos to get image analysis data
    final analyses = await analyzePhotos(imageUrls);

    // Convert the analyses into the format expected by generateStoryElements
    final imageAnalyses = analyses
        .map((analysis) => {
              'url': analysis,
              'objects': ['person', 'building', 'sky'], // Placeholder data
              'scene': {'outdoor': 0.9, 'urban': 0.8},
              'mood': 'happy',
              'timestamp': DateTime.now().toIso8601String(),
            })
        .toList();

    // Generate story elements from the analyses
    return generateStoryElements(imageAnalyses);
  }
}
