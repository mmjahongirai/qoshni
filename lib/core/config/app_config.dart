import 'package:qoshni/core/config/app_environment.dart';

/// Compile-time override keys (public values, not secrets).
abstract final class AppConfigDefines {
  static const String apiBaseUrl = 'QOSHNI_API_BASE_URL';
}

/// Immutable runtime configuration selected by flavor entrypoints.
class AppConfig {
  const AppConfig({
    required this.environment,
    required this.appName,
    required this.apiBaseUrl,
    required this.enableLogging,
  });

  factory AppConfig.forEnvironment(AppEnvironment environment) {
    return AppConfig(
      environment: environment,
      appName: _appNameFor(environment),
      apiBaseUrl: resolveApiBaseUrl(),
      enableLogging: !environment.isProduction,
    );
  }

  static String _appNameFor(AppEnvironment environment) {
    return switch (environment) {
      AppEnvironment.development => "QO'SHNI Dev",
      AppEnvironment.staging => "QO'SHNI Staging",
      AppEnvironment.production => "QO'SHNI",
    };
  }

  /// Public API origin from `--dart-define=QOSHNI_API_BASE_URL=...` only.
  static String resolveApiBaseUrl() {
    const primary = String.fromEnvironment(AppConfigDefines.apiBaseUrl);
    if (primary.isNotEmpty) {
      return primary;
    }
    const legacy = String.fromEnvironment('API_BASE_URL');
    if (legacy.isNotEmpty) {
      return legacy;
    }
    return '';
  }

  final AppEnvironment environment;
  final String appName;

  /// Backend API origin (scheme + host). Empty when not configured at build time.
  final String apiBaseUrl;
  final bool enableLogging;

  bool get apiConfigured => apiBaseUrl.trim().isNotEmpty;
}
