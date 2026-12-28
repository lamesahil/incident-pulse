import 'dart:ui_web' as ui_web;

import 'package:flutter/material.dart';
import 'package:web/web.dart' as web;

/// Native HTML5 `<video controls playsinline>` element rendered inside
/// Flutter Web with zero extra media-player bundle bloat.
class DemoVideoPlayer extends StatefulWidget {
  const DemoVideoPlayer({
    required this.src,
    this.poster = 'og-image.png',
    super.key,
  });

  final String src;
  final String poster;

  @override
  State<DemoVideoPlayer> createState() => _DemoVideoPlayerState();
}

class _DemoVideoPlayerState extends State<DemoVideoPlayer> {
  static int _nextViewId = 0;

  late final String _viewType;
  web.HTMLVideoElement? _videoElement;

  @override
  void initState() {
    super.initState();
    _viewType = 'incident-pulse-demo-video-${_nextViewId++}';

    ui_web.platformViewRegistry.registerViewFactory(_viewType, (int _) {
      final video = web.HTMLVideoElement()
        ..src = widget.src
        ..poster = widget.poster
        ..controls = true
        ..playsInline = true
        ..preload = 'metadata';

      video.style
        ..width = '100%'
        ..height = '100%'
        ..display = 'block'
        ..backgroundColor = '#070708'
        ..objectFit = 'contain';

      _videoElement = video;
      return video;
    });
  }

  @override
  void dispose() {
    final video = _videoElement;
    if (video != null) {
      video.pause();
      video.removeAttribute('src');
      video.load();
      _videoElement = null;
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return HtmlElementView(viewType: _viewType);
  }
}
