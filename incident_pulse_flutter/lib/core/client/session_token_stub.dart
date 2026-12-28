import 'dart:math';

String? _memoryToken;

String getOrCreateSessionToken() {
  return _memoryToken ??= generateSessionToken();
}

String generateSessionToken() {
  final rng = Random.secure();
  final bytes = List<int>.generate(12, (_) => rng.nextInt(256));
  final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  return 'ses_$hex';
}
