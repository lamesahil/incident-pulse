import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';

/// Wraps interactive rows, nav items, and chips so keyboard Tab navigation
/// always renders a crisp, unmistakable focus outline.
class FocusRingInkWell extends StatefulWidget {
  const FocusRingInkWell({
    required this.onTap,
    required this.child,
    this.borderRadius,
    this.hoverColor = AppPalette.surfaceElevated,
    this.focusColor,
    this.semanticLabel,
    super.key,
  });

  final VoidCallback? onTap;
  final Widget child;
  final BorderRadius? borderRadius;
  final Color hoverColor;
  final Color? focusColor;
  final String? semanticLabel;

  @override
  State<FocusRingInkWell> createState() => _FocusRingInkWellState();
}

class _FocusRingInkWellState extends State<FocusRingInkWell> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final radius =
        widget.borderRadius ?? BorderRadius.circular(AppTheme.radiusSharp);
    final ink = InkWell(
      onTap: widget.onTap,
      borderRadius: radius,
      hoverColor: widget.hoverColor,
      focusColor: widget.focusColor ?? AppPalette.cyan.withValues(alpha: 0.08),
      onFocusChange: (focused) {
        if (_focused != focused) setState(() => _focused = focused);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        curve: AppTheme.fastCurve,
        foregroundDecoration: _focused
            ? BoxDecoration(
                borderRadius: radius,
                border: Border.all(color: AppPalette.cyan, width: 1.5),
              )
            : null,
        child: widget.child,
      ),
    );

    if (widget.semanticLabel != null) {
      return Semantics(
        button: true,
        label: widget.semanticLabel,
        child: ink,
      );
    }
    return ink;
  }
}
