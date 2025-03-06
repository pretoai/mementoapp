import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

final aiServiceProvider = Provider<AIService>((ref) => AIService());

class StoryElements {
  final String title;
  final String location;
  final DateTime date;
  final List<String> people;
  final String narrative;
  final List<String> tags;
  final String mood;

  StoryElements({
    required this.title,
    required this.location,
    required this.date,
    required this.people,
    required this.narrative,
    required this.tags,
    required this.mood,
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
    );
  }
}

class AIService {
  static const String _baseUrl = 'https://build.nvidia.com/deepseek-ai/deepseek-r1';
  static const String _apiKey = String.fromEnvironment('DEEPSEEK_API_KEY');

  Future<StoryElements> extractStoryElements(List<String> imageUrls) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/vision'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'model': 'deepseek-r1-vision',
          'messages': [
            {
              'role': 'system',
              'content': '''You are an AI assistant that analyzes photos to extract story elements. Analyze the provided images and return a JSON object with the following elements:
                - title: A catchy title for the story
                - location: The location where the photos were taken (be specific)
                - date: The estimated date (YYYY-MM-DD format) based on visual clues
                - people: Array of people identified in the photos
                - narrative: A compelling story connecting all the photos
                - tags: Array of relevant tags/keywords
                - mood: The overall mood/emotion of the story

                Return ONLY the JSON object, no additional text.'''
            },
            {
              'role': 'user',
              'content': [
                {
                  'type': 'text',
                  'text': 'Analyze these photos and extract all story elements:'
                },
                ...imageUrls.map((url) => {
                  'type': 'image_url',
                  'url': url
                })
              ]
            }
          ],
          'max_tokens': 1000
        }),
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to extract story elements: ${response.body}');
      }

      final Map<String, dynamic> jsonResponse = jsonDecode(response.body);
      final content = jsonResponse['choices'][0]['message']['content'];
      final Map<String, dynamic> storyElements = jsonDecode(content);
      
      return StoryElements.fromJson(storyElements);
    } catch (e) {
      // Return default elements if extraction fails
      return StoryElements(
        title: 'My Story',
        location: 'Unknown Location',
        date: DateTime.now(),
        people: [],
        narrative: 'Failed to generate story elements. Please try again.',
        tags: [],
        mood: 'neutral',
      );
    }
  }

  Future<List<String>> analyzePhotos(List<String> photoUrls) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/vision'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'model': 'deepseek-r1-vision',
          'messages': [
            {
              'role': 'system',
              'content': 'You are a photo curator helping to select and order photos for a story. Analyze the quality, relevance, and narrative potential of each photo.'
            },
            {
              'role': 'user',
              'content': photoUrls.map((url) => {
                'type': 'image_url',
                'url': url
              }).toList()
            }
          ]
        }),
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to analyze photos: ${response.body}');
      }

      return photoUrls;
    } catch (e) {
      return photoUrls;
    }
  }

  Future<String> generateStoryNarrative({
    required List<String> imageUrls,
    required String location,
    required DateTime date,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/vision'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'model': 'deepseek-r1-vision',
          'messages': [
            {
              'role': 'system',
              'content': 'You are a storyteller helping to create engaging narratives from travel photos. Create a compelling story that connects the photos, location, and date.'
            },
            {
              'role': 'user',
              'content': [
                {
                  'type': 'text',
                  'text': 'Create a story about these photos taken in $location on ${date.toString()}'
                },
                ...imageUrls.map((url) => {
                  'type': 'image_url',
                  'url': url
                })
              ]
            }
          ]
        }),
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to generate narrative: ${response.body}');
      }

      final Map<String, dynamic> jsonResponse = jsonDecode(response.body);
      final content = jsonResponse['choices'][0]['message']['content'];
      return content ?? 'No narrative generated';
    } catch (e) {
      if (kDebugMode) {
        print('Error generating narrative: $e');
      }
      return 'Failed to generate narrative. Please try again later.';
    }
  }
} 