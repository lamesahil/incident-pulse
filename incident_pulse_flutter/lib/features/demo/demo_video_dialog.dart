import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import 'demo_video_player.dart';

/// Sleek obsidian modal hosting the self-contained walkthrough MP4 via a native
/// HTML5 `<video controls playsinline>` player.
class DemoVideoDialog extends StatelessWidget {
  const DemoVideoDialog({super.key});

  static const String videoAssetPath = 'assets/incident_pulse_demo.mp4';

  static Future<void> show(BuildContext context) {
    return showDialog<void>(
      context: context,
      barrierColor: AppPalette.canvas.withValues(alpha: 0.82),
      builder: (_) => const DemoVideoDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final dialogWidth = (size.width - 40).clamp(280.0, 920.0);

    return Dialog(
      insetPadding: const EdgeInsets.all(20),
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
                    Icons.play_circle_outline,
                    size: 16,
                    color: AppPalette.emerald,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'DEMO_VIDEO.MP4',
                    style: AppTheme.mono(
                      fontSize: 11.5,
                      color: AppPalette.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Flexible(
                    child: Text(
                      '00:48 · 1280×720 · 1.5 MB',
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
                  IconButton(
                    tooltip: 'Close demo video',
                    visualDensity: VisualDensity.compact,
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close, size: 17),
                  ),
                ],
              ),
            ),
            const AspectRatio(
              aspectRatio: 16 / 9,
              child: ColoredBox(
                color: AppPalette.terminal,
                child: DemoVideoPlayer(src: videoAssetPath),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppLayout.panelPadX,
                vertical: 10,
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
                  Expanded(
                    child: Text(
                      '48s live walkthrough · Simulate Outage → Timeline → Auto Post-Mortem → Resolve (English voiceover, H.264/AAC).',
                      style: AppTheme.mono(
                        fontSize: 10.5,
                        color: AppPalette.textMuted,
                        height: 1.4,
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
}
