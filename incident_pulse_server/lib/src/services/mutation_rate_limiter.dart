import 'package:serverpod/serverpod.dart';

/// Per-session in-memory token bucket rate limiter protecting the Starter
/// deployment without locking out multiple judges sharing campus WiFi.
///
/// Each client session gets 60 mutation tokens, refilling continuously at
/// 1 token/second and resetting to full capacity after 1 minute of inactivity.
final class MutationRateLimiter {
  MutationRateLimiter._();

  static const int maxTokens = 60;
  static const Duration window = Duration(minutes: 1);
  static const double _refillPerMs = maxTokens / 60000.0;
  static const int _pruneThreshold = 256;
  static const String sessionHeaderPrefix = 'incident-pulse-session:';

  static final RegExp _validSessionToken = RegExp(r'^[a-zA-Z0-9_-]{8,80}$');
  static final Map<String, _TokenBucket> _buckets = {};

  /// Consumes 1 token for the caller's client session (or IP/Serverpod session
  /// fallback when no client session token header is supplied).
  static void enforce(Session session, {required String action}) {
    final now = DateTime.now().toUtc();
    final key = _clientKey(session);

    if (_buckets.length >= _pruneThreshold) {
      _pruneIdle(now);
    }

    final bucket = _buckets[key];
    if (bucket == null || now.difference(bucket.lastRefill) >= window) {
      _buckets[key] = _TokenBucket(tokens: maxTokens - 1.0, lastRefill: now);
      return;
    }

    final elapsedMs = now.difference(bucket.lastRefill).inMilliseconds;
    if (elapsedMs > 0) {
      bucket
        ..tokens = (bucket.tokens + (elapsedMs * _refillPerMs))
            .clamp(0.0, maxTokens.toDouble())
        ..lastRefill = now;
    }

    if (bucket.tokens < 1.0) {
      final missing = 1.0 - bucket.tokens;
      final waitSeconds = (missing / (_refillPerMs * 1000.0)).ceil().clamp(1, 60);
      throw StateError(
        'Rate limit reached ($maxTokens actions/min per session) on "$action". Please wait ${waitSeconds}s and retry.',
      );
    }

    bucket.tokens -= 1.0;
  }

  static String _clientKey(Session session) {
    if (session is MethodCallSession) {
      final headers = session.request.headers;

      // Read from the already CORS-allowed X-Requested-With header so browser
      // cross-origin requests never fail preflight.
      final requestedWith = headers['x-requested-with']?.firstOrNull?.trim();
      if (requestedWith != null &&
          requestedWith.startsWith(sessionHeaderPrefix)) {
        final token = requestedWith.substring(sessionHeaderPrefix.length).trim();
        if (_validSessionToken.hasMatch(token)) {
          return 'demo:$token';
        }
      }

      final forwarded = headers['x-forwarded-for']?.firstOrNull;
      if (forwarded != null && forwarded.trim().isNotEmpty) {
        return 'ip:${forwarded.split(',').first.trim()}';
      }
      final realIp = headers['x-real-ip']?.firstOrNull;
      if (realIp != null && realIp.trim().isNotEmpty) {
        return 'ip:${realIp.trim()}';
      }
    }
    return 'session:${session.sessionId}';
  }

  static void _pruneIdle(DateTime now) {
    _buckets.removeWhere(
      (_, bucket) => now.difference(bucket.lastRefill) >= window,
    );
  }
}

final class _TokenBucket {
  _TokenBucket({required this.tokens, required this.lastRefill});

  double tokens;
  DateTime lastRefill;
}
