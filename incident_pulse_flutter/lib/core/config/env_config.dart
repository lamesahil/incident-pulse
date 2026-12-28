import 'package:flutter/foundation.dart';

/// Resolves the Serverpod API base URL for local dev or Serverpod Cloud builds.
///
/// Override at build/run time with:
/// `flutter build web --dart-define=SERVER_URL=https://your-api.serverpod.space/`
final class EnvConfig {
  const EnvConfig._();

  static const String _configuredUrl = String.fromEnvironment('SERVER_URL');

  static String get serverUrl {
    if (_configuredUrl.isNotEmpty) {
      return _ensureTrailingSlash(_configuredUrl);
    }

    if (kIsWeb) {
      final host = Uri.base.host;
      final isLocal = host == 'localhost' || host == '127.0.0.1';
      if (isLocal) {
        return 'http://localhost:8080/';
      }
      // Fallback when hosted behind the same origin; pass SERVER_URL on Cloud.
      return _ensureTrailingSlash(Uri.base.origin);
    }

    return 'http://localhost:8080/';
  }

  static String _ensureTrailingSlash(String url) =>
      url.endsWith('/') ? url : '$url/';
}
