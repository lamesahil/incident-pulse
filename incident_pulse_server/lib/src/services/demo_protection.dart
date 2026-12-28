import '../generated/protocol.dart';

/// Protects core seeded demo services from accidental deletion during live judging
/// without requiring a breaking database schema migration.
final class DemoProtection {
  const DemoProtection._();

  static const Set<String> protectedSlugs = {
    'api-gateway',
    'auth-sessions',
    'billing-workers',
    'realtime-streamer',
  };

  static bool isProtected(Service service) =>
      protectedSlugs.contains(service.slug);

  static void assertDeletable(Service service) {
    if (isProtected(service)) {
      throw StateError(
        'Protected demo service: "${service.name}" (${service.slug}) cannot be deleted in Live Demo Mode. You can still edit its status or simulate/resolve incidents against it.',
      );
    }
  }
}
