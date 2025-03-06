class AppConstants {
  // API Endpoints
  static const String baseUrl = 'https://api.memento.app';
  static const String openAiApiUrl = 'https://api.openai.com/v1';

  // Firebase Collections
  static const String usersCollection = 'users';
  static const String storiesCollection = 'stories';
  static const String commentsCollection = 'comments';

  // Storage Paths
  static const String userPhotosPath = 'user_photos';
  static const String storyPhotosPath = 'story_photos';

  // Routes
  static const String splashRoute = '/';
  static const String onboardingRoute = '/onboarding';
  static const String signInRoute = '/sign-in';
  static const String signUpRoute = '/sign-up';
  static const String homeRoute = '/home';
  static const String profileRoute = '/profile';
  static const String createStoryRoute = '/create-story';
  static const String storyViewRoute = '/story/:id';
  static const String editProfileRoute = '/edit-profile';
  static const String settingsRoute = '/settings';

  // Shared Preferences Keys
  static const String isOnboardedKey = 'is_onboarded';
  static const String userIdKey = 'user_id';
  static const String themeKey = 'theme';
  static const String themeModeKey = 'theme_mode';
  static const String pushNotificationsKey = 'push_notifications';
  static const String emailNotificationsKey = 'email_notifications';

  // Validation
  static const int minPasswordLength = 6;
  static const int maxPhotosPerStory = 10;
  static const int minPhotosPerStory = 1;

  // UI Constants
  static const double defaultPadding = 16.0;
  static const double defaultRadius = 8.0;
  static const double maxWidth = 600.0;

  // Animation Durations
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
  static const Duration splashScreenDuration = Duration(seconds: 2);

  // Error Messages
  static const String errorNetworkMessage = 'Please check your internet connection';
  static const String errorGenericMessage = 'Something went wrong. Please try again';
  static const String errorInvalidCredentials = 'Invalid email or password';
  static const String errorWeakPassword = 'Password must be at least 6 characters';
  static const String errorInvalidEmail = 'Please enter a valid email address';
} 