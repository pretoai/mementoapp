class Env {
  static const String deepseekApiKey = String.fromEnvironment(
    'DEEPSEEK_API_KEY',
    defaultValue: '',
  );

  static bool get hasDeepseekApiKey => deepseekApiKey.isNotEmpty;
} 