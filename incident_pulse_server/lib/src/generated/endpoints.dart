/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:incident_pulse_server/src/generated/incident.dart' as _ix5n0svs;
import 'package:incident_pulse_server/src/generated/incident_severity.dart'
    as _icb85xfm;
import 'package:incident_pulse_server/src/generated/incident_state.dart'
    as _iv2zyhil;
import 'package:incident_pulse_server/src/generated/service.dart' as _i9u6usup;
import 'package:incident_pulse_server/src/generated/status_update.dart'
    as _iky11nqp;
import 'package:serverpod/serverpod.dart' as _is;
import '../endpoints/incident_endpoint.dart' as _idvfe0v9;
import '../endpoints/pulse_stream_endpoint.dart' as _ipd9xb34;
import '../endpoints/service_endpoint.dart' as _ihicv58o;
import '../endpoints/status_update_endpoint.dart' as _iwopmppf;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'incident': _idvfe0v9.IncidentEndpoint()
        ..initialize(server, 'incident', null),
      'pulseStream': _ipd9xb34.PulseStreamEndpoint()
        ..initialize(server, 'pulseStream', null),
      'service': _ihicv58o.ServiceEndpoint()
        ..initialize(server, 'service', null),
      'statusUpdate': _iwopmppf.StatusUpdateEndpoint()
        ..initialize(server, 'statusUpdate', null),
    };
    connectors['incident'] = _is.EndpointConnector(
      name: 'incident',
      endpoint: endpoints['incident']!,
      methodConnectors: {
        'list': _is.MethodConnector(
          name: 'list',
          params: {
            'serviceId': _is.ParameterDescription(
              name: 'serviceId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'state': _is.ParameterDescription(
              name: 'state',
              type: _is.getType<_iv2zyhil.IncidentState?>(),
              nullable: true,
            ),
            'severity': _is.ParameterDescription(
              name: 'severity',
              type: _is.getType<_icb85xfm.IncidentSeverity?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['incident'] as _idvfe0v9.IncidentEndpoint).list(
                session,
                serviceId: params['serviceId'],
                state: params['state'],
                severity: params['severity'],
                limit: params['limit'],
              ),
        ),
        'getById': _is.MethodConnector(
          name: 'getById',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['incident'] as _idvfe0v9.IncidentEndpoint).getById(
                session,
                params['id'],
              ),
        ),
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'incident': _is.ParameterDescription(
              name: 'incident',
              type: _is.getType<_ix5n0svs.Incident>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['incident'] as _idvfe0v9.IncidentEndpoint).create(
                session,
                params['incident'],
              ),
        ),
        'update': _is.MethodConnector(
          name: 'update',
          params: {
            'incident': _is.ParameterDescription(
              name: 'incident',
              type: _is.getType<_ix5n0svs.Incident>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['incident'] as _idvfe0v9.IncidentEndpoint).update(
                session,
                params['incident'],
              ),
        ),
        'delete': _is.MethodConnector(
          name: 'delete',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['incident'] as _idvfe0v9.IncidentEndpoint).delete(
                session,
                params['id'],
              ),
        ),
        'simulateOutage': _is.MethodConnector(
          name: 'simulateOutage',
          params: {
            'serviceId': _is.ParameterDescription(
              name: 'serviceId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['incident'] as _idvfe0v9.IncidentEndpoint)
                  .simulateOutage(session, serviceId: params['serviceId']),
        ),
        'quickResolve': _is.MethodConnector(
          name: 'quickResolve',
          params: {
            'incidentId': _is.ParameterDescription(
              name: 'incidentId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['incident'] as _idvfe0v9.IncidentEndpoint)
                  .quickResolve(session, params['incidentId']),
        ),
        'generatePostMortem': _is.MethodConnector(
          name: 'generatePostMortem',
          params: {
            'incidentId': _is.ParameterDescription(
              name: 'incidentId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['incident'] as _idvfe0v9.IncidentEndpoint)
                  .generatePostMortem(session, params['incidentId']),
        ),
      },
    );
    connectors['pulseStream'] = _is.EndpointConnector(
      name: 'pulseStream',
      endpoint: endpoints['pulseStream']!,
      methodConnectors: {
        'subscribe': _is.MethodStreamConnector(
          name: 'subscribe',
          params: {
            'serviceId': _is.ParameterDescription(
              name: 'serviceId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['pulseStream'] as _ipd9xb34.PulseStreamEndpoint)
                  .subscribe(session, serviceId: params['serviceId']),
        ),
      },
    );
    connectors['service'] = _is.EndpointConnector(
      name: 'service',
      endpoint: endpoints['service']!,
      methodConnectors: {
        'list': _is.MethodConnector(
          name: 'list',
          params: {
            'includeIncidents': _is.ParameterDescription(
              name: 'includeIncidents',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['service'] as _ihicv58o.ServiceEndpoint).list(
                session,
                includeIncidents: params['includeIncidents'],
              ),
        ),
        'getById': _is.MethodConnector(
          name: 'getById',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['service'] as _ihicv58o.ServiceEndpoint).getById(
                session,
                params['id'],
              ),
        ),
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'service': _is.ParameterDescription(
              name: 'service',
              type: _is.getType<_i9u6usup.Service>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['service'] as _ihicv58o.ServiceEndpoint).create(
                session,
                params['service'],
              ),
        ),
        'update': _is.MethodConnector(
          name: 'update',
          params: {
            'service': _is.ParameterDescription(
              name: 'service',
              type: _is.getType<_i9u6usup.Service>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['service'] as _ihicv58o.ServiceEndpoint).update(
                session,
                params['service'],
              ),
        ),
        'delete': _is.MethodConnector(
          name: 'delete',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['service'] as _ihicv58o.ServiceEndpoint).delete(
                session,
                params['id'],
              ),
        ),
        'seedDemoData': _is.MethodConnector(
          name: 'seedDemoData',
          params: {},
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['service'] as _ihicv58o.ServiceEndpoint).seedDemoData(
                session,
              ),
        ),
      },
    );
    connectors['statusUpdate'] = _is.EndpointConnector(
      name: 'statusUpdate',
      endpoint: endpoints['statusUpdate']!,
      methodConnectors: {
        'listByIncident': _is.MethodConnector(
          name: 'listByIncident',
          params: {
            'incidentId': _is.ParameterDescription(
              name: 'incidentId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['statusUpdate'] as _iwopmppf.StatusUpdateEndpoint)
                  .listByIncident(session, params['incidentId']),
        ),
        'getById': _is.MethodConnector(
          name: 'getById',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['statusUpdate'] as _iwopmppf.StatusUpdateEndpoint)
                  .getById(session, params['id']),
        ),
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'update': _is.ParameterDescription(
              name: 'update',
              type: _is.getType<_iky11nqp.StatusUpdate>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['statusUpdate'] as _iwopmppf.StatusUpdateEndpoint)
                  .create(session, params['update']),
        ),
        'update': _is.MethodConnector(
          name: 'update',
          params: {
            'update': _is.ParameterDescription(
              name: 'update',
              type: _is.getType<_iky11nqp.StatusUpdate>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['statusUpdate'] as _iwopmppf.StatusUpdateEndpoint)
                  .update(session, params['update']),
        ),
        'delete': _is.MethodConnector(
          name: 'delete',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['statusUpdate'] as _iwopmppf.StatusUpdateEndpoint)
                  .delete(session, params['id']),
        ),
      },
    );
  }
}
