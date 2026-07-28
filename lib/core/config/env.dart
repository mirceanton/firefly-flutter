/// Compile-time values, populated via `--dart-define-from-file=.env` in debug
/// builds for fast local iteration. Never present in release builds unless
/// explicitly passed at build time.
class Env {
  Env._();

  static const String fireflyBaseUrl = String.fromEnvironment(
    'FIREFLY_BASE_URL',
  );

  static const String fireflyPat = String.fromEnvironment('FIREFLY_PAT');

  static bool get hasDebugDefaults =>
      fireflyBaseUrl.isNotEmpty && fireflyPat.isNotEmpty;
}
