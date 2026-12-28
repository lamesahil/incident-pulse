import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';

class MetricStripItem {
  const MetricStripItem({
    required this.label,
    required this.value,
    required this.meta,
    this.valueColor = AppPalette.textPrimary,
  });

  final String label;
  final String value;
  final String meta;
  final Color valueColor;
}

/// Sleek horizontal hairline-divided metric strip with reserved height to prevent shifts.
class MetricStrip extends StatelessWidget {
  const MetricStrip({required this.items, super.key});

  final List<MetricStripItem> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppPalette.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusPanel),
        border: Border.all(color: AppPalette.border),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isSingleRow = constraints.maxWidth >= 700;
          if (isSingleRow) {
            return IntrinsicHeight(
              child: Row(
                children: [
                  for (var i = 0; i < items.length; i++) ...[
                    Expanded(child: _MetricCell(item: items[i])),
                    if (i < items.length - 1)
                      const VerticalDivider(
                        width: 1,
                        thickness: 1,
                        color: AppPalette.border,
                      ),
                  ],
                ],
              ),
            );
          }

          return Column(
            children: [
              for (var i = 0; i < items.length; i += 2) ...[
                IntrinsicHeight(
                  child: Row(
                    children: [
                      Expanded(child: _MetricCell(item: items[i])),
                      const VerticalDivider(
                        width: 1,
                        thickness: 1,
                        color: AppPalette.border,
                      ),
                      Expanded(
                        child: i + 1 < items.length
                            ? _MetricCell(item: items[i + 1])
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ),
                ),
                if (i + 2 < items.length) const Divider(height: 1),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _MetricCell extends StatelessWidget {
  const _MetricCell({required this.item});

  final MetricStripItem item;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 74),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppLayout.panelPadX,
          vertical: 14,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              item.label,
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.ellipsis,
              style: AppTheme.labelCaps(),
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 2,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  item.value,
                  maxLines: 1,
                  softWrap: false,
                  style: AppTheme.mono(
                    fontSize: 22,
                    color: item.valueColor,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.5,
                  ),
                ),
                Text(
                  item.meta,
                  maxLines: 1,
                  softWrap: false,
                  style: AppTheme.mono(
                    fontSize: 11,
                    color: AppPalette.textMuted,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
