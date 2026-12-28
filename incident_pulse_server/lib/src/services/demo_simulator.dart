import '../generated/protocol.dart';

/// Describes a realistic simulated incident used by Live Demo Mode.
final class SimulatedScenario {
  const SimulatedScenario({
    required this.title,
    required this.summary,
    required this.openingNote,
    required this.severity,
    required this.region,
    required this.assignee,
  });

  final String title;
  final String summary;
  final String openingNote;
  final IncidentSeverity severity;
  final String region;
  final String assignee;
}

/// Deterministic rotating catalog of realistic outage scenarios.
final class DemoSimulator {
  const DemoSimulator._();

  static const List<SimulatedScenario> _scenarios = [
    SimulatedScenario(
      title: 'Connection pool exhaustion on primary DB',
      summary:
          'Active connection count spiked to 100% after burst traffic triggered cascading query timeouts.',
      openingNote:
          'Pager triggered on p99 latency > 4.2s. Isolating runaway worker pool.',
      severity: IncidentSeverity.sev1,
      region: 'us-east-1',
      assignee: 'On-Call Bot',
    ),
    SimulatedScenario(
      title: 'Elevated 502 error rate at edge ingress',
      summary:
          'Upstream health checks intermittently failing following regional load-balancer drain.',
      openingNote:
          'Shifting traffic away from affected availability zone while inspecting upstream resets.',
      severity: IncidentSeverity.sev1,
      region: 'eu-central-1',
      assignee: 'SRE Auto-Triage',
    ),
    SimulatedScenario(
      title: 'Cache stampede on hot read endpoints',
      summary:
          'Redis eviction surge reduced hit ratio from 96% to 38%, increasing origin response time.',
      openingNote:
          'Enabled request coalescing guardrails; monitoring p95 recovery across nodes.',
      severity: IncidentSeverity.sev2,
      region: 'ap-south-1',
      assignee: 'Platform Duty',
    ),
    SimulatedScenario(
      title: 'Delayed event consumer acknowledgements',
      summary:
          'Message backlog exceeded SLA threshold after retry storm on downstream webhook targets.',
      openingNote:
          'Throttling failing webhook subscribers and scaling consumer concurrency.',
      severity: IncidentSeverity.sev2,
      region: 'us-west-2',
      assignee: 'On-Call Bot',
    ),
    SimulatedScenario(
      title: 'TLS handshake spikes during cert rotation',
      summary:
          'Brief chain-validation errors observed across legacy clients after automated certificate rollout.',
      openingNote:
          'Verifying intermediate bundle propagation across edge PoPs.',
      severity: IncidentSeverity.sev2,
      region: 'eu-west-1',
      assignee: 'Security Ops',
    ),
  ];

  static SimulatedScenario pick(int seed) =>
      _scenarios[seed.abs() % _scenarios.length];

  static String resolutionMessage(IncidentSeverity severity) {
    return switch (severity) {
      IncidentSeverity.sev1 =>
        'Traffic stabilized after automated failover and pool reset. Error rate back to 0.00%; marking service OPERATIONAL.',
      IncidentSeverity.sev2 =>
        'Latency and saturation returned inside SLA budget after mitigation rollout. Resolving incident.',
      IncidentSeverity.sev3 || IncidentSeverity.sev4 =>
        'Metrics returned to nominal baseline. Closing simulated incident.',
    };
  }
}
