class AppConfig {
  static const String appName = 'Memento';
  static const String appVersion = '1.0.0';
  static const String appBuildNumber = '1';

  // URLs
  static const String privacyPolicyUrl = 'https://memento.app/privacy';
  static const String termsOfServiceUrl = 'https://memento.app/terms';
  static const String supportEmail = 'support@memento.app';
  static const String websiteUrl = 'https://memento.app';

  // API Configuration
  static const int apiTimeout = 30; // seconds
  static const int maxRetries = 3;

  // App Settings
  static const int maxPhotosPerStory = 10;
  static const int minPhotosPerStory = 1;
  static const int maxStoryTitleLength = 100;
  static const int maxStoryDescriptionLength = 1000;

  // Cache Configuration
  static const Duration cacheDuration = Duration(days: 7);
  static const int maxCacheSize = 100 * 1024 * 1024; // 100 MB

  // Feature Flags
  static const bool enableAppleSignIn = false;
  static const bool enableLocationSharing = true;
  static const bool enablePhotoFilters = false;
  static const bool enableStorySharing = true;

  // Analytics
  static const bool enableCrashReporting = true;
  static const bool enableAnalytics = true;
  static const String analyticsCollectionEnabled = 'analytics_enabled';
} 