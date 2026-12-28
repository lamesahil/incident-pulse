import 'package:flutter/material.dart';

import 'app.dart';
import 'core/client/pulse_client.dart';
import 'state/pulse_controller.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  final client = createPulseClient();
  final controller = PulseController(client: client);

  runApp(IncidentPulseApp(controller: controller));
}
