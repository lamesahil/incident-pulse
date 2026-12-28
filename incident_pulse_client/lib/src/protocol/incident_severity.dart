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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

enum IncidentSeverity implements _isc.SerializableModel {
  sev1,
  sev2,
  sev3,
  sev4;

  static IncidentSeverity fromJson(String name) {
    switch (name) {
      case 'sev1':
        return IncidentSeverity.sev1;
      case 'sev2':
        return IncidentSeverity.sev2;
      case 'sev3':
        return IncidentSeverity.sev3;
      case 'sev4':
        return IncidentSeverity.sev4;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "IncidentSeverity"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
