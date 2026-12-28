import 'package:flutter/material.dart';
import 'package:incident_pulse_client/incident_pulse_client.dart';

import '../../core/theme/app_theme.dart';
import '../../widgets/status_badge.dart';

/// Modal dialog for creating or editing a monitored [Service].
class ServiceDialog extends StatefulWidget {
  const ServiceDialog({this.existing, super.key});

  final Service? existing;

  static Future<Service?> show(BuildContext context, {Service? existing}) {
    return showDialog<Service>(
      context: context,
      builder: (_) => ServiceDialog(existing: existing),
    );
  }

  @override
  State<ServiceDialog> createState() => _ServiceDialogState();
}

class _ServiceDialogState extends State<ServiceDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameCtrl;
  late final TextEditingController _slugCtrl;
  late final TextEditingController _categoryCtrl;
  late final TextEditingController _urlCtrl;
  late final TextEditingController _uptimeCtrl;
  late ServiceStatus _status;

  @override
  void initState() {
    super.initState();
    final item = widget.existing;
    _nameCtrl = TextEditingController(text: item?.name ?? '');
    _slugCtrl = TextEditingController(text: item?.slug ?? '');
    _categoryCtrl = TextEditingController(text: item?.category ?? 'Core API');
    _urlCtrl = TextEditingController(text: item?.endpointUrl ?? '');
    _uptimeCtrl = TextEditingController(
      text: (item?.uptimePercent ?? 99.95).toStringAsFixed(2),
    );
    _status = item?.status ?? ServiceStatus.operational;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _slugCtrl.dispose();
    _categoryCtrl.dispose();
    _urlCtrl.dispose();
    _uptimeCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final now = DateTime.now().toUtc();
    final parsedUptime = double.tryParse(_uptimeCtrl.text.trim()) ?? 99.95;
    final endpoint = _urlCtrl.text.trim();
    final slug = _slugCtrl.text.trim();
    final existing = widget.existing;

    final result = Service(
      id: existing?.id,
      name: _nameCtrl.text.trim(),
      slug: slug.isEmpty ? _nameCtrl.text.trim() : slug,
      category: _categoryCtrl.text.trim(),
      endpointUrl: endpoint.isEmpty ? null : endpoint,
      status: _status,
      uptimePercent: parsedUptime.clamp(0, 100).toDouble(),
      createdAt: existing?.createdAt ?? now,
      updatedAt: now,
    );
    Navigator.of(context).pop(result);
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existing != null;
    final maxWidth = (MediaQuery.sizeOf(context).width - 64).clamp(240.0, 460.0);

    return AlertDialog(
      title: Text(isEditing ? 'Edit Service' : 'Add Service'),
      content: SizedBox(
        width: maxWidth,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Service Name',
                    hintText: 'e.g. API Gateway',
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Service name is required'
                      : null,
                ),
                const SizedBox(height: 12),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final slugField = TextFormField(
                      controller: _slugCtrl,
                      style: AppTheme.mono(
                        fontSize: 12,
                        color: AppPalette.textPrimary,
                      ),
                      decoration: const InputDecoration(
                        labelText: 'Slug (optional)',
                        hintText: 'api-gateway',
                      ),
                    );
                    final catField = TextFormField(
                      controller: _categoryCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Category',
                        hintText: 'Edge, Payments...',
                      ),
                    );
                    if (constraints.maxWidth < 320) {
                      return Column(
                        children: [
                          slugField,
                          const SizedBox(height: 12),
                          catField,
                        ],
                      );
                    }
                    return Row(
                      children: [
                        Expanded(child: slugField),
                        const SizedBox(width: 12),
                        Expanded(child: catField),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _urlCtrl,
                  style: AppTheme.mono(
                    fontSize: 12,
                    color: AppPalette.textPrimary,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Health Check URL (optional)',
                    hintText: 'https://api.example.com/health',
                  ),
                ),
                const SizedBox(height: 12),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final statusField = DropdownButtonFormField<ServiceStatus>(
                      value: _status,
                      dropdownColor: AppPalette.surfaceElevated,
                      style: AppTheme.mono(
                        fontSize: 11.5,
                        color: AppPalette.textPrimary,
                      ),
                      decoration: const InputDecoration(labelText: 'Status'),
                      items: ServiceStatus.values
                          .map(
                            (s) => DropdownMenuItem(
                              value: s,
                              child: OneLineText(serviceStatusLabel(s)),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value != null) setState(() => _status = value);
                      },
                    );
                    final uptimeField = TextFormField(
                      controller: _uptimeCtrl,
                      style: AppTheme.mono(
                        fontSize: 12,
                        color: AppPalette.textPrimary,
                      ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(
                        labelText: 'Uptime %',
                      ),
                      validator: (v) {
                        final n = double.tryParse(v?.trim() ?? '');
                        if (n == null || n < 0 || n > 100) {
                          return 'Enter 0 to 100';
                        }
                        return null;
                      },
                    );
                    if (constraints.maxWidth < 320) {
                      return Column(
                        children: [
                          statusField,
                          const SizedBox(height: 12),
                          uptimeField,
                        ],
                      );
                    }
                    return Row(
                      children: [
                        Expanded(flex: 3, child: statusField),
                        const SizedBox(width: 12),
                        Expanded(flex: 2, child: uptimeField),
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
          child: OneLineText(isEditing ? 'Save Changes' : 'Create Service'),
        ),
      ],
    );
  }
}
