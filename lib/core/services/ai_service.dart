import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dart_openai/dart_openai.dart';
import '../config/env.dart';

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
  AIService() {
    OpenAI.apiKey = Env.deepseekApiKey;
    OpenAI.baseUrl = 'https://integrate.api.nvidia.com/v1';
  }

  Future<StoryElements> extractStoryElements(List<String> imageUrls) async {
    if (!Env.hasDeepseekApiKey) {
      throw Exception('DeepSeek API key not configured');
    }

    try {
      final completion = await OpenAI.instance.chat.create(
        model: 'deepseek-ai/deepseek-r1',
        messages: [
          OpenAIChatCompletionChoiceMessageModel(
            role: OpenAIChatMessageRole.system,
            content: [
              OpenAIChatCompletionChoiceMessageContentItemModel.text(
                '''You are an AI assistant that analyzes photos to extract story elements. Analyze the provided images and return a JSON object with the following elements:
              - title: A catchy title for the story
              - location: The location where the photos were taken (be specific)
              - date: The estimated date (YYYY-MM-DD format) based on visual clues
              - people: Array of people identified in the photos
              - narrative: A compelling story connecting all the photos
              - tags: Array of relevant tags/keywords
              - mood: The overall mood/emotion of the story

              Return ONLY the JSON object, no additional text.'''
              )
            ]
          ),
          OpenAIChatCompletionChoiceMessageModel(
            role: OpenAIChatMessageRole.user,
            content: [
              OpenAIChatCompletionChoiceMessageContentItemModel.text(
                'Analyze these photos and extract all story elements:'
              ),
              ...imageUrls.map((url) => 
                OpenAIChatCompletionChoiceMessageContentItemModel.imageUrl(url)
              )
            ]
          ),
        ],
        temperature: 0.6,
        maxTokens: 1000,
        topP: 0.7,
      );

      final content = completion.choices.first.message.content;
      final Map<String, dynamic> storyElements = jsonDecode(content as String);
      
      return StoryElements.fromJson(storyElements);
    } catch (e) {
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
    if (!Env.hasDeepseekApiKey) {
      throw Exception('DeepSeek API key not configured');
    }

    try {

      return photoUrls;
    } catch (e) {
      return photoUrls;
    }
  }
} 