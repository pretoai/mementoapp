class Env {
  static const String deepseekApiKey = String.fromEnvironment(
    'DEEPSEEK_API_KEY',
    defaultValue:
        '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',
  );

  static bool get hasDeepseekApiKey => deepseekApiKey.isNotEmpty;
}
