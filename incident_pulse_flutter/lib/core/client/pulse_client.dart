import 'package:http/http.dart' as http;
import 'package:incident_pulse_client/incident_pulse_client.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

import '../config/env_config.dart';
import 'session_token.dart';

/// Attaches the browser tab's demo session token via the CORS-whitelisted
/// `X-Requested-With` header so judges on shared WiFi get isolated rate buckets.
final class _DemoSessionHttpClient extends http.BaseClient {
  _DemoSessionHttpClient({required this.sessionToken})
      : _inner = http.Client();

  final String sessionToken;
  final http.Client _inner;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) {
    request.headers['x-requested-with'] =
        'incident-pulse-session:$sessionToken';
    return _inner.send(request);
  }

  @override
  void close() {
    _inner.close();
    super.close();
  }
}

/// Creates the generated Serverpod [Client] wired to Flutter connectivity events
/// and a per-tab demo session token header.
Client createPulseClient({String? serverUrl}) {
  final url = serverUrl ?? EnvConfig.serverUrl;
  final sessionToken = getOrCreateDemoSessionToken();
  return Client(
    url,
    httpClientOverride: _DemoSessionHttpClient(sessionToken: sessionToken),
  )..connectivityMonitor = FlutterConnectivityMonitor();
}
