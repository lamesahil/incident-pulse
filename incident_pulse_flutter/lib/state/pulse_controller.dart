import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:incident_pulse_client/incident_pulse_client.dart';

enum PulseConnectionState {
  connecting,
  live,
  reconnecting,
}

/// Manages services, incidents, filters, CRUD mutations, and the live WebSocket stream.
class PulseController extends ChangeNotifier {
  PulseController({required this.client});

  final Client client;

  static const int _maxEvents = 120;

  List<Service> _services = const [];
  List<Incident> _incidents = const [];
  final List<PulseEvent> _events = [];

  bool _loading = false;
  bool _busy = false;
  bool _simulating = false;
  bool _disposed = false;
  String? _error;
  final Set<int> _resolvingIds = {};

  int? _filterServiceId;
  IncidentState? _filterState;
  IncidentSeverity? _filterSeverity;
  String _searchQuery = '';

  PulseConnectionState _connectionState = PulseConnectionState.connecting;
  StreamSubscription<PulseEvent>? _streamSubscription;
  Timer? _reconnectTimer;
  int _reconnectAttempts = 0;

  List<Service> get services => _services;
  List<Incident> get incidents => _incidents;
  List<PulseEvent> get events => List.unmodifiable(_events);

  bool get loading => _loading;
  bool get busy => _busy;
  bool get simulating => _simulating;
  bool isResolving(int incidentId) => _resolvingIds.contains(incidentId);
  String? get error => _error;
  PulseConnectionState get connectionState => _connectionState;

  int? get filterServiceId => _filterServiceId;
  IncidentState? get filterState => _filterState;
  IncidentSeverity? get filterSeverity => _filterSeverity;
  String get searchQuery => _searchQuery;

  List<Incident> get filteredIncidents {
    final query = _searchQuery.trim().toLowerCase();
    return _incidents.where((incident) {
      if (_filterServiceId != null && incident.serviceId != _filterServiceId) {
        return false;
      }
      if (_filterState != null && incident.state != _filterState) {
        return false;
      }
      if (_filterSeverity != null && incident.severity != _filterSeverity) {
        return false;
      }
      if (query.isEmpty) {
        return true;
      }
      final serviceName = serviceNameById(incident.serviceId).toLowerCase();
      return incident.title.toLowerCase().contains(query) ||
          incident.summary.toLowerCase().contains(query) ||
          (incident.assignee?.toLowerCase().contains(query) ?? false) ||
          (incident.affectedRegion?.toLowerCase().contains(query) ?? false) ||
          serviceName.contains(query);
    }).toList();
  }

  int get activeIncidentCount =>
      _incidents.where((i) => i.state != IncidentState.resolved).length;

  int get sev1OutageCount => _incidents
      .where(
        (i) =>
            i.severity == IncidentSeverity.sev1 &&
            i.state != IncidentState.resolved,
      )
      .length;

  int get operationalServiceCount =>
      _services.where((s) => s.status == ServiceStatus.operational).length;

  double get averageUptime {
    if (_services.isEmpty) return 100.0;
    final total = _services.fold<double>(0, (sum, s) => sum + s.uptimePercent);
    return total / _services.length;
  }

  Service? serviceById(int id) {
    for (final service in _services) {
      if (service.id == id) return service;
    }
    return null;
  }

  String serviceNameById(int id) => serviceById(id)?.name ?? 'Service #$id';

  Future<void> start() async {
    await refreshAll();
    _connectStream();
  }

  Future<void> refreshAll({bool silent = false}) async {
    if (!silent) {
      _loading = true;
      _error = null;
      _safeNotify();
    }

    try {
      final results = await Future.wait<Object>([
        client.service.list(includeIncidents: false),
        client.incident.list(limit: 200),
      ]);
      if (_disposed) return;

      _services = results[0] as List<Service>;
      _incidents = results[1] as List<Incident>;
      _error = null;
    } catch (err) {
      if (_disposed) return;
      _error = 'Unable to reach Serverpod API: $err';
    } finally {
      _loading = false;
      _safeNotify();
    }
  }

  void setFilters({
    int? serviceId,
    bool clearService = false,
    IncidentState? state,
    bool clearState = false,
    IncidentSeverity? severity,
    bool clearSeverity = false,
  }) {
    if (clearService) {
      _filterServiceId = null;
    } else if (serviceId != null) {
      _filterServiceId = serviceId;
    }
    if (clearState) {
      _filterState = null;
    } else if (state != null) {
      _filterState = state;
    }
    if (clearSeverity) {
      _filterSeverity = null;
    } else if (severity != null) {
      _filterSeverity = severity;
    }
    _safeNotify();
  }

  void clearFilters() {
    _filterServiceId = null;
    _filterState = null;
    _filterSeverity = null;
    _searchQuery = '';
    _safeNotify();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    _safeNotify();
  }

  Future<void> seedDemoData() async {
    await _runMutation(() async {
      await client.service.seedDemoData();
      await refreshAll(silent: true);
    });
  }

  Future<Service> saveService(Service service) async {
    return _runMutation(() async {
      final saved = service.id == null
          ? await client.service.create(service)
          : (await client.service.update(service))!;
      await refreshAll(silent: true);
      return saved;
    });
  }

  Future<void> deleteService(int id) async {
    await _runMutation(() async {
      await client.service.delete(id);
      if (_filterServiceId == id) {
        _filterServiceId = null;
      }
      await refreshAll(silent: true);
    });
  }

  Future<Incident> saveIncident(Incident incident) async {
    return _runMutation(() async {
      final saved = incident.id == null
          ? await client.incident.create(incident)
          : (await client.incident.update(incident))!;
      await refreshAll(silent: true);
      return saved;
    });
  }

  Future<void> deleteIncident(int id) async {
    await _runMutation(() async {
      await client.incident.delete(id);
      await refreshAll(silent: true);
    });
  }

  Future<Incident?> fetchIncidentDetail(int id) {
    return client.incident.getById(id);
  }

  Future<StatusUpdate> postStatusUpdate({
    required int incidentId,
    required String message,
    required String author,
    required IncidentState stateAfter,
  }) async {
    return _runMutation(() async {
      final created = await client.statusUpdate.create(
        StatusUpdate(
          incidentId: incidentId,
          message: message,
          author: author,
          stateAfter: stateAfter,
          createdAt: DateTime.now().toUtc(),
        ),
      );
      await refreshAll(silent: true);
      return created;
    });
  }

  Future<void> deleteStatusUpdate(int updateId) async {
    await _runMutation(() async {
      await client.statusUpdate.delete(updateId);
      await refreshAll(silent: true);
    });
  }

  /// Triggers a live simulated SEV1/SEV2 outage on the backend.
  ///
  /// When the WebSocket stream is connected, UI state updates directly from the
  /// incoming [PulseEvent] stream with zero full-page reload.
  Future<Incident> simulateOutage({int? serviceId}) async {
    _simulating = true;
    _safeNotify();
    try {
      final created = await client.incident.simulateOutage(
        serviceId: serviceId,
      );
      if (_connectionState != PulseConnectionState.live) {
        await refreshAll(silent: true);
      }
      return created;
    } finally {
      _simulating = false;
      _safeNotify();
    }
  }

  Future<String> generatePostMortem(int incidentId) {
    return client.incident.generatePostMortem(incidentId);
  }

  /// Resolves an active incident in one click and lets WebSockets update all views.
  Future<Incident?> quickResolve(int incidentId) async {
    if (_resolvingIds.contains(incidentId)) return null;
    _resolvingIds.add(incidentId);
    _safeNotify();
    try {
      final resolved = await client.incident.quickResolve(incidentId);
      if (_connectionState != PulseConnectionState.live) {
        await refreshAll(silent: true);
      }
      return resolved;
    } finally {
      _resolvingIds.remove(incidentId);
      _safeNotify();
    }
  }

  void reconnectStreamNow() {
    _reconnectTimer?.cancel();
    _reconnectAttempts = 0;
    _connectStream();
  }

  void _connectStream() {
    if (_disposed) return;

    _streamSubscription?.cancel();
    _connectionState = _reconnectAttempts == 0
        ? PulseConnectionState.connecting
        : PulseConnectionState.reconnecting;
    _safeNotify();

    try {
      final stream = client.pulseStream.subscribe();
      _streamSubscription = stream.listen(
        _handleStreamEvent,
        onError: (_) => _scheduleReconnect(),
        onDone: _scheduleReconnect,
        cancelOnError: true,
      );
    } catch (_) {
      _scheduleReconnect();
    }
  }

  void _handleStreamEvent(PulseEvent event) {
    if (_disposed) return;

    _reconnectAttempts = 0;
    _connectionState = PulseConnectionState.live;
    _events.insert(0, event);
    if (_events.length > _maxEvents) {
      _events.removeRange(_maxEvents, _events.length);
    }
    _safeNotify();

    if (event.eventType != 'stream.connected') {
      unawaited(refreshAll(silent: true));
    }
  }

  void _scheduleReconnect() {
    if (_disposed) return;

    _streamSubscription?.cancel();
    _streamSubscription = null;
    _connectionState = PulseConnectionState.reconnecting;
    _safeNotify();

    _reconnectAttempts = (_reconnectAttempts + 1).clamp(1, 6);
    final delaySeconds = 1 << (_reconnectAttempts - 1); // 1s, 2s, 4s... up to 32s
    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(Duration(seconds: delaySeconds), _connectStream);
  }

  Future<T> _runMutation<T>(Future<T> Function() action) async {
    _busy = true;
    _safeNotify();
    try {
      return await action();
    } finally {
      _busy = false;
      _safeNotify();
    }
  }

  void _safeNotify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    final sub = _streamSubscription;
    _streamSubscription = null;
    if (sub != null) {
      unawaited(sub.cancel());
    }
    unawaited(client.closeStreamingMethodConnections());
    super.dispose();
  }
}
