import 'dart:io';

import 'package:serverpod/serverpod.dart';

import 'src/generated/endpoints.dart';
import 'src/generated/protocol.dart';

/// Bootstraps the Incident Pulse Serverpod instance and mounts Flutter Web.
void run(List<String> args) async {
  final pod = Serverpod(
    args,
    Protocol(),
    Endpoints(),
  );

  // Serve the compiled Flutter Web dashboard alongside the API on Serverpod's
  // Relic-powered web server (built into web/app by `serverpod run flutter_build`).
  final webAppDir = Directory('web/app');
  final indexFile = File('${webAppDir.path}/index.html');
  if (webAppDir.existsSync() && indexFile.existsSync()) {
    pod.webServer.addRoute(
      FlutterRoute(webAppDir),
    );
  }

  await pod.start();
}
