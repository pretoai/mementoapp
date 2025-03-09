class Env {
  static const String deepseekApiKey = String.fromEnvironment(
    'DEEPSEEK_API_KEY',
    defaultValue:
        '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',
  );

  static bool get hasDeepseekApiKey => deepseekApiKey.isNotEmpty;
}
