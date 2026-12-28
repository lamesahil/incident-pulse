import 'dart:math';

import 'package:web/web.dart' as web;

const String _storageKey = 'incident_pulse_demo_session';

/// Persists a unique demo session token per browser tab using sessionStorage
/// so reloads preserve the bucket while separate judges/tabs stay isolated.
String getOrCreateSessionToken() {
  try {
    final existing = web.window.sessionStorage.getItem(_storageKey);
    if (existing != null && existing.length >= 8) {
      return existing;
    }
    final created = _generateToken();
    web.window.sessionStorage.setItem(_storageKey, created);
    return created;
  } catch (_) {
    return _generateToken();
  }
}

String _generateToken() {
  final rng = Random.secure();
  final bytes = List<int>.generate(12, (_) => rng.nextInt(256));
  final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  return 'ses_$hex';
}
