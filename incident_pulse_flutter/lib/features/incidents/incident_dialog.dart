import 'package:flutter/material.dart';
import 'package:incident_pulse_client/incident_pulse_client.dart';

import '../../core/theme/app_theme.dart';
import '../../widgets/status_badge.dart';

/// Modal dialog for reporting or editing an [Incident].
class IncidentDialog extends StatefulWidget {
  const IncidentDialog({
    required this.services,
    this.existing,
    this.initialServiceId,
    super.key,
  });

  final List<Service> services;
  final Incident? existing;
  final int? initialServiceId;

  static Future<Incident?> show(
    BuildContext context, {
    required List<Service> services,
    Incident? existing,
    int? initialServiceId,
  }) {
    return showDialog<Incident>(
      context: context,
      builder: (_) => IncidentDialog(
        services: services,
        existing: existing,
        initialServiceId: initialServiceId,
      ),
    );
  }

  @override
  State<IncidentDialog> createState() => _IncidentDialogState();
}

class _IncidentDialogState extends State<IncidentDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _titleCtrl;
  late final TextEditingController _summaryCtrl;
  late final TextEditingController _regionCtrl;
  late final TextEditingController _assigneeCtrl;
  late int _serviceId;
  late IncidentSeverity _severity;
  late IncidentState _state;

  @override
  void initState() {
    super.initState();
    final item = widget.existing;
    _serviceId = item?.serviceId ??
        widget.initialServiceId ??
        widget.services.first.id!;
    _titleCtrl = TextEditingController(text: item?.title ?? '');
    _summaryCtrl = TextEditingController(text: item?.summary ?? '');
    _regionCtrl = TextEditingController(text: item?.affectedRegion ?? '');
    _assigneeCtrl = TextEditingController(text: item?.assignee ?? '');
    _severity = item?.severity ?? IncidentSeverity.sev2;
    _state = item?.state ?? IncidentState.investigating;
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _summaryCtrl.dispose();
    _regionCtrl.dispose();
    _assigneeCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final now = DateTime.now().toUtc();
    final existing = widget.existing;
    final region = _regionCtrl.text.trim();
    final assignee = _assigneeCtrl.text.trim();

    final result = Incident(
      id: existing?.id,
      serviceId: _serviceId,
      title: _titleCtrl.text.trim(),
      summary: _summaryCtrl.text.trim(),
      severity: _severity,
      state: _state,
      affectedRegion: region.isEmpty ? null : region,
      assignee: assignee.isEmpty ? null : assignee,
      startedAt: existing?.startedAt ?? now,
      resolvedAt: _state == IncidentState.resolved
          ? (existing?.resolvedAt ?? now)
          : null,
      updatedAt: now,
    );
    Navigator.of(context).pop(result);
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existing != null;
    final maxWidth = (MediaQuery.sizeOf(context).width - 64).clamp(240.0, 500.0);

    return AlertDialog(
      title: Text(isEditing ? 'Edit Incident' : 'Report Incident'),
      content: SizedBox(
        width: maxWidth,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<int>(
                  value: _serviceId,
                  dropdownColor: AppPalette.surfaceElevated,
                  decoration: const InputDecoration(
                    labelText: 'Affected Service',
                  ),
                  items: widget.services
                      .map(
                        (s) => DropdownMenuItem(
                          value: s.id!,
                          child: OneLineText(s.name),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) setState(() => _serviceId = value);
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _titleCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Incident Title',
                    hintText: 'e.g. Elevated 5xx rate on checkout API',
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Incident title is required'
                      : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _summaryCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Summary',
                    hintText: 'Impact, symptoms, and initial triage notes',
                  ),
                ),
                const SizedBox(height: 12),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final sevField = DropdownButtonFormField<IncidentSeverity>(
                      value: _severity,
                      dropdownColor: AppPalette.surfaceElevated,
                      style: AppTheme.mono(
                        fontSize: 11.5,
                        color: AppPalette.textPrimary,
                      ),
                      decoration: const InputDecoration(labelText: 'Severity'),
                      items: IncidentSeverity.values
                          .map(
                            (sev) => DropdownMenuItem(
                              value: sev,
                              child: OneLineText(severityTextLabel(sev)),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => _severity = value);
                        }
                      },
                    );
                    final stateField = DropdownButtonFormField<IncidentState>(
                      value: _state,
                      dropdownColor: AppPalette.surfaceElevated,
                      style: AppTheme.mono(
                        fontSize: 11.5,
                        color: AppPalette.textPrimary,
                      ),
                      decoration: const InputDecoration(labelText: 'State'),
                      items: IncidentState.values
                          .map(
                            (st) => DropdownMenuItem(
                              value: st,
                              child: OneLineText(incidentStateLabel(st)),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value != null) setState(() => _state = value);
                      },
                    );
                    if (constraints.maxWidth < 360) {
                      return Column(
                        children: [
                          sevField,
                          const SizedBox(height: 12),
                          stateField,
                        ],
                      );
                    }
                    return Row(
                      children: [
                        Expanded(child: sevField),
                        const SizedBox(width: 12),
                        Expanded(child: stateField),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 12),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final regionField = TextFormField(
                      controller: _regionCtrl,
                      style: AppTheme.mono(
                        fontSize: 12,
                        color: AppPalette.textPrimary,
                      ),
                      decoration: const InputDecoration(
                        labelText: 'Region (optional)',
                        hintText: 'ap-south-1',
                      ),
                    );
                    final assigneeField = TextFormField(
                      controller: _assigneeCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Assignee (optional)',
                        hintText: 'On-call owner',
                      ),
                    );
                    if (constraints.maxWidth < 340) {
                      return Column(
                        children: [
                          regionField,
                          const SizedBox(height: 12),
                          assigneeField,
                        ],
                      );
                    }
                    return Row(
                      children: [
                        Expanded(child: regionField),
                        const SizedBox(width: 12),
                        Expanded(child: assigneeField),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const OneLineText('Cancel'),
        ),
        FilledButton(
          onPressed: _submit,
          child: OneLineText(isEditing ? 'Save Incident' : 'Create Incident'),
        ),
      ],
    );
  }
}
