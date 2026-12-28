import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class DemoVideoPlayer extends StatelessWidget {
  const DemoVideoPlayer({required this.src, super.key});

  final String src;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppPalette.terminal,
      alignment: Alignment.center,
      child: Text(
        '> Demo video playback is available in the Flutter Web dashboard ($src).',
        style: AppTheme.mono(fontSize: 11.5, color: AppPalette.textMuted),
      ),
    );
  }
}
