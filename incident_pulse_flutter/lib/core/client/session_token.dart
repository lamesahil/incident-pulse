import 'session_token_stub.dart'
    if (dart.library.js_interop) 'session_token_web.dart' as impl;

/// Returns a stable per-tab demo session identifier for rate limiting.
String getOrCreateDemoSessionToken() => impl.getOrCreateSessionToken();
