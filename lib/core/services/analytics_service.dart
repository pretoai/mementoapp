import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final analyticsServiceProvider = Provider<AnalyticsService>((ref) => AnalyticsService());

class AnalyticsService {
  final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;

  // User Events
  Future<void> logSignIn(String method) async {
    await _analytics.logLogin(loginMethod: method);
  }

  Future<void> logSignUp(String method) async {
    await _analytics.logSignUp(signUpMethod: method);
  }

  Future<void> logProfileUpdate() async {
    await _analytics.logEvent(name: 'profile_update');
  }

  // Story Events
  Future<void> logStoryCreate({
    required String storyId,
    required int photoCount,
    required bool usedAI,
    required Duration processingTime,
  }) async {
    await _analytics.logEvent(
      name: 'story_create',
      parameters: {
        'story_id': storyId,
        'photo_count': photoCount,
        'used_ai': usedAI,
        'processing_time_ms': processingTime.inMilliseconds,
      },
    );
  }

  Future<void> logStoryView(String storyId) async {
    await _analytics.logEvent(
      name: 'story_view',
      parameters: {
        'story_id': storyId,
      },
    );
  }

  Future<void> logStoryShare(String storyId) async {
    await _analytics.logShare(
      contentType: 'story',
      itemId: storyId,
      method: 'unknown',
    );
  }

  Future<void> logStoryLike(String storyId) async {
    await _analytics.logEvent(
      name: 'story_like',
      parameters: {
        'story_id': storyId,
      },
    );
  }

  Future<void> logStoryDelete(String storyId) async {
    await _analytics.logEvent(
      name: 'story_delete',
      parameters: {
        'story_id': storyId,
      },
    );
  }

  // AI Performance Events
  Future<void> logAIAnalysis({
    required String storyId,
    required Duration analysisTime,
    required bool success,
    String? errorMessage,
  }) async {
    await _analytics.logEvent(
      name: 'ai_analysis',
      parameters: {
        'story_id': storyId,
        'analysis_time_ms': analysisTime.inMilliseconds,
        'success': success,
        if (errorMessage != null) 'error_message': errorMessage,
      },
    );
  }

  Future<void> logAIPhotoSelection({
    required String storyId,
    required int totalPhotos,
    required int selectedPhotos,
    required Duration selectionTime,
  }) async {
    await _analytics.logEvent(
      name: 'ai_photo_selection',
      parameters: {
        'story_id': storyId,
        'total_photos': totalPhotos,
        'selected_photos': selectedPhotos,
        'selection_time_ms': selectionTime.inMilliseconds,
      },
    );
  }

  Future<void> logAINarrativeGeneration({
    required String storyId,
    required Duration generationTime,
    required int narrativeLength,
    required bool success,
    String? errorMessage,
  }) async {
    await _analytics.logEvent(
      name: 'ai_narrative_generation',
      parameters: {
        'story_id': storyId,
        'generation_time_ms': generationTime.inMilliseconds,
        'narrative_length': narrativeLength,
        'success': success,
        if (errorMessage != null) 'error_message': errorMessage,
      },
    );
  }

  // Feature Usage Events
  Future<void> logFeatureUse(String featureName) async {
    await _analytics.logEvent(
      name: 'feature_use',
      parameters: {
        'feature_name': featureName,
      },
    );
  }

  Future<void> logError({
    required String errorCode,
    required String message,
    String? stackTrace,
  }) async {
    await _analytics.logEvent(
      name: 'app_error',
      parameters: {
        'error_code': errorCode,
        'message': message,
        if (stackTrace != null) 'stack_trace': stackTrace,
      },
    );
  }

  // Screen Tracking
  Future<void> logScreenView(String screenName) async {
    await _analytics.logScreenView(screenName: screenName);
  }

  // User Properties
  Future<void> setUserProperties({
    required int storyCount,
    required bool isPremium,
    required String userType,
  }) async {
    await _analytics.setUserProperty(name: 'story_count', value: storyCount.toString());
    await _analytics.setUserProperty(name: 'is_premium', value: isPremium.toString());
    await _analytics.setUserProperty(name: 'user_type', value: userType);
  }
} 