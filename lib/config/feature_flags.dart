class FeatureFlags {
  const FeatureFlags._();

  static const bool debugTestScenario = bool.fromEnvironment(
    'DEBUG_TEST_SCENARIO',
    defaultValue: true,
  );
}
