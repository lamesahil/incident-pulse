import 'package:flutter/material.dart';
import 'package:incident_pulse_client/incident_pulse_client.dart';

import '../../core/theme/app_theme.dart';
import '../../core/utils/time_format.dart';
import '../../state/pulse_controller.dart';
import '../../widgets/status_badge.dart';
import 'post_mortem_dialog.dart';

/// Right-hand architectural slide-over displaying an incident's StatusUpdate timeline.
class IncidentDetailDrawer extends StatefulWidget {
  const IncidentDetailDrawer({
    required this.controller,
    required this.incident,
    super.key,
  });

  final PulseController controller;
  final Incident incident;

  static Future<void> show(
    BuildContext context, {
    required PulseController controller,
    required Incident incident,
  }) {
    return showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Close incident timeline',
      barrierColor: AppPalette.canvas.withValues(alpha: 0.78),
      transitionDuration: AppTheme.fastDuration,
      pageBuilder: (_, __, ___) {
        return Align(
          alignment: Alignment.centerRight,
          child: Material(
            color: Colors.transparent,
            child: IncidentDetailDrawer(
              controller: controller,
              incident: incident,
            ),
          ),
        );
      },
      transitionBuilder: (_, animation, __, child) {
        final offset = Tween<Offset>(
          begin: const Offset(1, 0),
          end: Offset.zero,
        ).animate(
          CurvedAnimation(parent: animation, curve: AppTheme.fastCurve),
        );
        return SlideTransition(position: offset, child: child);
      },
    );
  }

  @override
  State<IncidentDetailDrawer> createState() => _IncidentDetailDrawerState();
}

class _IncidentDetailDrawerState extends State<IncidentDetailDrawer> {
  final _messageCtrl = TextEditingController();
  final _authorCtrl = TextEditingController(text: 'On-Call Lead');

  late Incident _incident;
  late IncidentState _nextState;
  bool _loadingDetail = true;
  bool _posting = false;
  bool _resolving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _incident = widget.incident;
    _nextState = widget.incident.state;
    _reload();
  }

  @override
  void dispose() {
    _messageCtrl.dispose();
    _authorCtrl.dispose();
    super.dispose();
  }

  Future<void> _reload() async {
    final id = _incident.id;
    if (id == null) return;
    setState(() {
      _loadingDetail = true;
      _error = null;
    });
    try {
      final fetched = await widget.controller.fetchIncidentDetail(id);
      if (!mounted) return;
      if (fetched != null) {
        setState(() {
          _incident = fetched;
          _nextState = fetched.state;
        });
      }
    } catch (err) {
      if (!mounted) return;
      setState(() => _error = 'Failed to load timeline: $err');
    } finally {
      if (mounted) setState(() => _loadingDetail = false);
    }
  }

  Future<void> _postUpdate() async {
    final message = _messageCtrl.text.trim();
    if (message.isEmpty || _incident.id == null) {
      setState(() => _error = 'Please enter an update message before posting.');
      return;
    }
    setState(() {
      _posting = true;
      _error = null;
    });
    try {
      await widget.controller.postStatusUpdate(
        incidentId: _incident.id!,
        message: message,
        author: _authorCtrl.text.trim().isEmpty
            ? 'Operator'
            : _authorCtrl.text.trim(),
        stateAfter: _nextState,
      );
      _messageCtrl.clear();
      await _reload();
    } catch (err) {
      if (!mounted) return;
      setState(() => _error = 'Could not post update: $err');
    } finally {
      if (mounted) setState(() => _posting = false);
    }
  }

  Future<void> _deleteUpdate(int updateId) async {
    try {
      await widget.controller.deleteStatusUpdate(updateId);
      await _reload();
    } catch (err) {
      if (!mounted) return;
      setState(() => _error = 'Could not delete update: $err');
    }
  }

  Future<void> _quickResolve() async {
    final id = _incident.id;
    if (id == null || _resolving) return;
    setState(() {
      _resolving = true;
      _error = null;
    });
    try {
      final resolved = await widget.controller.quickResolve(id);
      if (!mounted) return;
      if (resolved != null) {
        setState(() {
          _incident = resolved;
          _nextState = resolved.state;
        });
      }
      await _reload();
    } catch (err) {
      if (!mounted) return;
      setState(() => _error = 'Could not resolve incident: $err');
    } finally {
      if (mounted) setState(() => _resolving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final drawerWidth = screenWidth < 540 ? screenWidth : 500.0;
    final updates = _incident.updates ?? const <StatusUpdate>[];
    final serviceName = _incident.service?.name ??
        widget.controller.serviceNameById(_incident.serviceId);

    return Container(
      width: drawerWidth,
      height: double.infinity,
      decoration: const BoxDecoration(
        color: AppPalette.sidebar,
        border: Border(left: BorderSide(color: AppPalette.borderStrong)),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              constraints: const BoxConstraints(
                minHeight: AppLayout.topBarHeight,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: AppLayout.panelPadX,
                vertical: 8,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        SeverityBadge(severity: _incident.severity),
                        IncidentStateBadge(state: _incident.state),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (_incident.id != null) ...[
                    SizedBox(
                      height: 28,
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 9),
                          minimumSize: const Size(0, 28),
                          side: const BorderSide(
                            color: AppPalette.borderStrong,
                          ),
                          foregroundColor: AppPalette.textPrimary,
                        ),
                        onPressed: () => PostMortemDialog.show(
                          context,
                          controller: widget.controller,
                          incident: _incident,
                        ),
                        icon: const Icon(
                          Icons.description_outlined,
                          size: 13,
                          color: AppPalette.cyan,
                        ),
                        label: OneLineText(
                          'Post-Mortem',
                          style: AppTheme.mono(
                            fontSize: 10.5,
                            color: AppPalette.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                  ],
                  if (_incident.state != IncidentState.resolved &&
                      _incident.id != null) ...[
                    SizedBox(
                      width: 78,
                      height: 28,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          minimumSize: const Size(78, 28),
                          side: BorderSide(
                            color: AppPalette.emerald.withValues(alpha: 0.55),
                          ),
                          foregroundColor: AppPalette.emerald,
                        ),
                        onPressed: _resolving ? null : _quickResolve,
                        child: _resolving
                            ? const SizedBox(
                                width: 12,
                                height: 12,
                                child: CircularProgressIndicator(
                                  strokeWidth: 1.8,
                                  color: AppPalette.emerald,
                                ),
                              )
                            : OneLineText(
                                'Resolve',
                                style: AppTheme.mono(
                                  fontSize: 11,
                                  color: AppPalette.emerald,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(width: 4),
                  ],
                  IconButton(
                    tooltip: 'Refresh timeline',
                    visualDensity: VisualDensity.compact,
                    onPressed: _reload,
                    icon: const Icon(Icons.refresh, size: 17),
                  ),
                  IconButton(
                    tooltip: 'Close incident drawer',
                    visualDensity: VisualDensity.compact,
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close, size: 18),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppLayout.panelPadX),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _incident.title,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.3,
                        color: AppPalette.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 12,
                      runSpacing: 6,
                      children: [
                        Text(
                          serviceName,
                          style: AppTheme.mono(
                            fontSize: 11,
                            color: AppPalette.cyan,
                          ),
                        ),
                        if (_incident.affectedRegion != null)
                          Text(
                            _incident.affectedRegion!,
                            style: AppTheme.mono(
                              fontSize: 11,
                              color: AppPalette.textMuted,
                            ),
                          ),
                        if (_incident.assignee != null)
                          Text(
                            'owner:${_incident.assignee}',
                            style: AppTheme.mono(
                              fontSize: 11,
                              color: AppPalette.textSecondary,
                            ),
                          ),
                      ],
                    ),
                    if (_incident.summary.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      _HangingQuoteCallout(text: _incident.summary),
                    ],
                    if (_error != null) ...[
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: AppPalette.terminal,
                          borderRadius:
                              BorderRadius.circular(AppTheme.radiusSharp),
                          border: Border.all(color: AppPalette.red),
                        ),
                        child: Text(
                          '[ERROR] $_error',
                          style: AppTheme.mono(
                            fontSize: 11.5,
                            color: AppPalette.red,
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 22),
                    Text(
                      'STATUS TIMELINE (${updates.length})',
                      style: AppTheme.labelCaps(),
                    ),
                    const SizedBox(height: 12),
                    ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 120),
                      child: _loadingDetail
                          ? Text(
                              '> loading updates...',
                              style: AppTheme.mono(
                                fontSize: 11.5,
                                color: AppPalette.textMuted,
                              ),
                            )
                          : updates.isEmpty
                              ? Text(
                                  '> no updates posted yet',
                                  style: AppTheme.mono(
                                    fontSize: 11.5,
                                    color: AppPalette.textMuted,
                                  ),
                                )
                              : Column(
                                  children: updates
                                      .map(
                                        (update) => _TimelineEntry(
                                          update: update,
                                          onDelete: update.id == null
                                              ? null
                                              : () => _deleteUpdate(update.id!),
                                        ),
                                      )
                                      .toList(),
                                ),
                    ),
                  ],
                ),
              ),
            ),
            const Divider(height: 1),
            Container(
              color: AppPalette.surface,
              padding: const EdgeInsets.all(AppLayout.panelPadX),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('POST STATUS UPDATE', style: AppTheme.labelCaps()),
                  const SizedBox(height: 10),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final stacked = constraints.maxWidth < 340;
                      final authorField = TextField(
                        controller: _authorCtrl,
                        style: const TextStyle(fontSize: 12.5),
                        decoration: const InputDecoration(
                          labelText: 'Author',
                          isDense: true,
                        ),
                      );
                      final stateField = DropdownButtonFormField<IncidentState>(
                        value: _nextState,
                        dropdownColor: AppPalette.surfaceElevated,
                        style: AppTheme.mono(
                          fontSize: 11,
                          color: AppPalette.textPrimary,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Transition To',
                          isDense: true,
                        ),
                        items: IncidentState.values
                            .map(
                              (s) => DropdownMenuItem(
                                value: s,
                                child: OneLineText(incidentStateLabel(s)),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => _nextState = value);
                          }
                        },
                      );

                      if (stacked) {
                        return Column(
                          children: [
                            authorField,
                            const SizedBox(height: 10),
                            stateField,
                          ],
                        );
                      }

                      return Row(
                        children: [
                          Expanded(child: authorField),
                          const SizedBox(width: 10),
                          Expanded(child: stateField),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _messageCtrl,
                    maxLines: 2,
                    style: const TextStyle(fontSize: 12.5),
                    decoration: const InputDecoration(
                      hintText: 'Investigation notes or mitigation steps...',
                    ),
                  ),
                  const SizedBox(height: 10),
                  FilledButton.icon(
                    onPressed: _posting ? null : _postUpdate,
                    icon: _posting
                        ? const SizedBox(
                            width: 13,
                            height: 13,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppPalette.canvas,
                            ),
                          )
                        : const Icon(Icons.send, size: 14),
                    label: OneLineText(
                      _posting ? 'Publishing...' : 'Publish Update Live',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Callout block with a hanging opening quotation mark placed outside the text edge.
class _HangingQuoteCallout extends StatelessWidget {
  const _HangingQuoteCallout({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(10, 12, 14, 12),
      decoration: BoxDecoration(
        color: AppPalette.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusSharp),
        border: Border.all(color: AppPalette.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 14,
            child: Text(
              '“',
              textAlign: TextAlign.right,
              style: AppTheme.mono(
                fontSize: 16,
                color: AppPalette.textMuted,
                fontWeight: FontWeight.w700,
                height: 1.05,
              ),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              '$text”',
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w400,
                color: AppPalette.textSecondary,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TimelineEntry extends StatelessWidget {
  const _TimelineEntry({
    required this.update,
    this.onDelete,
  });

  final StatusUpdate update;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final color = incidentStateColor(update.stateAfter);
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppPalette.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusSharp),
        border: Border(
          left: BorderSide(color: color, width: 2),
          top: const BorderSide(color: AppPalette.border),
          right: const BorderSide(color: AppPalette.border),
          bottom: const BorderSide(color: AppPalette.border),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      update.author,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppPalette.textPrimary,
                      ),
                    ),
                    IncidentStateBadge(state: update.stateAfter),
                    Text(
                      TimeFormat.clock(update.createdAt),
                      style: AppTheme.mono(
                        fontSize: 10.5,
                        color: AppPalette.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              if (onDelete != null)
                IconButton(
                  tooltip: 'Delete update',
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 26,
                    minHeight: 26,
                  ),
                  onPressed: onDelete,
                  icon: const Icon(
                    Icons.delete_outline,
                    size: 14,
                    color: AppPalette.textMuted,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 10,
                child: Text(
                  '“',
                  textAlign: TextAlign.right,
                  style: AppTheme.mono(
                    fontSize: 13,
                    color: AppPalette.textMuted,
                    fontWeight: FontWeight.w700,
                    height: 1.15,
                  ),
                ),
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  '${update.message}”',
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w400,
                    color: AppPalette.textSecondary,
                    height: 1.48,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
