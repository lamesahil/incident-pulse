import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:incident_pulse_client/incident_pulse_client.dart';

import '../../core/theme/app_theme.dart';
import '../../state/pulse_controller.dart';

/// Terminal-styled Markdown preview modal for Serverpod's auto-generated
/// incident post-mortem report, with one-click clipboard export.
class PostMortemDialog extends StatefulWidget {
  const PostMortemDialog({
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
    return showDialog<void>(
      context: context,
      builder: (_) => PostMortemDialog(
        controller: controller,
        incident: incident,
      ),
    );
  }

  @override
  State<PostMortemDialog> createState() => _PostMortemDialogState();
}

class _PostMortemDialogState extends State<PostMortemDialog> {
  String? _markdown;
  String? _error;
  bool _loading = true;
  bool _copied = false;
  Timer? _copiedReset;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _copiedReset?.cancel();
    super.dispose();
  }

  Future<void> _load() async {
    final id = widget.incident.id;
    if (id == null) {
      setState(() {
        _loading = false;
        _error = 'Incident ID is missing.';
      });
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final report = await widget.controller.generatePostMortem(id);
      if (!mounted) return;
      setState(() => _markdown = report);
    } catch (err) {
      if (!mounted) return;
      setState(() => _error = 'Failed to generate post-mortem: $err');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _copy() async {
    final text = _markdown;
    if (text == null || text.isEmpty) return;
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    setState(() => _copied = true);
    _copiedReset?.cancel();
    _copiedReset = Timer(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copied = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final dialogWidth = (size.width - 48).clamp(280.0, 780.0);
    final maxBodyHeight = (size.height * 0.62).clamp(240.0, 560.0);
    final lineCount = _markdown?.split('\n').length ?? 0;

    return Dialog(
      insetPadding: const EdgeInsets.all(24),
      backgroundColor: AppPalette.terminal,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radiusPanel),
        side: const BorderSide(color: AppPalette.borderStrong),
      ),
      child: SizedBox(
        width: dialogWidth,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: 46,
              padding: const EdgeInsets.symmetric(
                horizontal: AppLayout.panelPadX,
              ),
              decoration: const BoxDecoration(
                color: AppPalette.surface,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(AppTheme.radiusPanel),
                ),
                border: Border(bottom: BorderSide(color: AppPalette.border)),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.description_outlined,
                    size: 15,
                    color: AppPalette.cyan,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'POST-MORTEM.MD',
                    style: AppTheme.mono(
                      fontSize: 11.5,
                      color: AppPalette.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Flexible(
                    child: Text(
                      '#${widget.incident.id ?? '—'}${lineCount > 0 ? ' · $lineCount lines' : ''}',
                      maxLines: 1,
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.mono(
                        fontSize: 10.5,
                        color: AppPalette.textMuted,
                      ),
                    ),
                  ),
                  const Spacer(),
                  SizedBox(
                    width: 132,
                    height: 30,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        minimumSize: const Size(132, 30),
                        side: BorderSide(
                          color: _copied
                              ? AppPalette.emerald.withValues(alpha: 0.7)
                              : AppPalette.borderStrong,
                        ),
                        foregroundColor: _copied
                            ? AppPalette.emerald
                            : AppPalette.textPrimary,
                      ),
                      onPressed:
                          _markdown == null || _loading ? null : _copy,
                      icon: Icon(
                        _copied ? Icons.check : Icons.copy_all_outlined,
                        size: 14,
                        color: _copied
                            ? AppPalette.emerald
                            : AppPalette.textSecondary,
                      ),
                      label: OneLineText(
                        _copied ? 'Copied' : 'Copy Markdown',
                        style: AppTheme.mono(
                          fontSize: 10.5,
                          color: _copied
                              ? AppPalette.emerald
                              : AppPalette.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  IconButton(
                    tooltip: 'Close post-mortem preview',
                    visualDensity: VisualDensity.compact,
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close, size: 17),
                  ),
                ],
              ),
            ),
            ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: 220,
                maxHeight: maxBodyHeight,
              ),
              child: _loading
                  ? Padding(
                      padding: const EdgeInsets.all(AppLayout.panelPadX),
                      child: Text(
                        '> compiling markdown report from postgres timeline...',
                        style: AppTheme.mono(
                          fontSize: 11.5,
                          color: AppPalette.textMuted,
                        ),
                      ),
                    )
                  : _error != null
                      ? Padding(
                          padding: const EdgeInsets.all(AppLayout.panelPadX),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '[ERROR] $_error',
                                style: AppTheme.mono(
                                  fontSize: 11.5,
                                  color: AppPalette.red,
                                ),
                              ),
                              const SizedBox(height: 12),
                              OutlinedButton(
                                onPressed: _load,
                                child: const OneLineText('Retry'),
                              ),
                            ],
                          ),
                        )
                      : SingleChildScrollView(
                          padding: const EdgeInsets.all(AppLayout.panelPadX),
                          child: SelectableText.rich(
                            _highlightMarkdown(_markdown ?? ''),
                          ),
                        ),
            ),
            Container(
              height: 44,
              padding: const EdgeInsets.symmetric(
                horizontal: AppLayout.panelPadX,
              ),
              decoration: const BoxDecoration(
                color: AppPalette.surface,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(AppTheme.radiusPanel),
                ),
                border: Border(top: BorderSide(color: AppPalette.border)),
              ),
              child: Row(
                children: [
                  Flexible(
                    child: Text(
                      'Generated locally on Serverpod from Postgres records — zero external API key required.',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.mono(
                        fontSize: 10.5,
                        color: AppPalette.textMuted,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const OneLineText('Close'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  TextSpan _highlightMarkdown(String raw) {
    final lines = raw.split('\n');
    final spans = <InlineSpan>[];

    for (var i = 0; i < lines.length; i++) {
      final line = lines[i];
      final suffix = i < lines.length - 1 ? '\n' : '';
      final TextStyle style;
      if (line.startsWith('# ')) {
        style = AppTheme.mono(
          fontSize: 13.5,
          color: AppPalette.textPrimary,
          fontWeight: FontWeight.w700,
          height: 1.55,
        );
      } else if (line.startsWith('## ')) {
        style = AppTheme.mono(
          fontSize: 12,
          color: AppPalette.cyan,
          fontWeight: FontWeight.w700,
          height: 1.65,
        );
      } else if (line.startsWith('> ')) {
        style = AppTheme.mono(
          fontSize: 11.5,
          color: AppPalette.emerald,
          height: 1.55,
        );
      } else if (line.startsWith('- [ ] ')) {
        style = AppTheme.mono(
          fontSize: 11.5,
          color: AppPalette.amber,
          height: 1.55,
        );
      } else if (line.startsWith('- **`')) {
        style = AppTheme.mono(
          fontSize: 11.5,
          color: AppPalette.textPrimary,
          height: 1.6,
        );
      } else if (line.startsWith('_No status updates')) {
        style = AppTheme.mono(
          fontSize: 11.5,
          color: AppPalette.textMuted,
          height: 1.55,
        );
      } else if (line.startsWith('**Affected Service:**')) {
        style = AppTheme.mono(
          fontSize: 11.5,
          color: AppPalette.emerald,
          fontWeight: FontWeight.w600,
          height: 1.55,
        );
      } else if (line.startsWith('|')) {
        style = AppTheme.mono(
          fontSize: 11.2,
          color: line.contains('---')
              ? AppPalette.textMuted
              : AppPalette.textSecondary,
          height: 1.55,
        );
      } else {
        style = AppTheme.mono(
          fontSize: 11.5,
          color: AppPalette.textPrimary,
          height: 1.55,
        );
      }
      spans.add(TextSpan(text: '$line$suffix', style: style));
    }

    return TextSpan(children: spans);
  }
}
