import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/theme.dart';

/// A figure with the name of what it measures, for example "Distance" above "560.8 km".
class StatTile extends StatelessWidget {
  const StatTile({
    super.key,
    required this.label,
    required this.value,
    this.valueTooltip,
    this.detail,
    this.detailColor,
    this.detailTooltip,
    this.isProminent = false,
  });

  final String label;
  final String value;

  /// Text displayed when the pointer hovers the value, for example a time spelled out with its units.
  final String? valueTooltip;

  /// Optional complement of the value, for example a difference with a previous value.
  final String? detail;
  final Color? detailColor;
  final String? detailTooltip;

  /// Displays the value larger, for the figures read from a distance.
  final bool isProminent;

  @override
  Widget build(BuildContext context) {
    final detail = this.detail;
    final valueStyle = isProminent
        ? context.textStyles.headlineSmall
        : context.textStyles.titleMedium;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.textStyles.labelMedium?.copyWith(
            color: context.colors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 4),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: _withTooltip(
            valueTooltip,
            Text(
              value,
              maxLines: 1,
              style: valueStyle?.copyWith(
                fontWeight: FontWeight.w800,
                fontFeatures: AppTheme.tabularFigures,
              ),
            ),
          ),
        ),
        if (detail != null) ...[
          const SizedBox(height: 2),
          _withTooltip(
            detailTooltip,
            Text(
              detail,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textStyles.bodySmall?.copyWith(
                color: detailColor ?? context.colors.onSurfaceVariant,
                fontWeight: FontWeight.w600,
                fontFeatures: AppTheme.tabularFigures,
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _withTooltip(String? message, Widget child) {
    if (message == null) {
      return child;
    }

    return Tooltip(message: message, child: child);
  }
}

/// Lays out figures in columns of equal width: as many as fit, at least [minimumColumns].
class StatGrid extends StatelessWidget {
  const StatGrid({
    super.key,
    required this.children,
    this.minimumColumns = 2,
    this.minimumColumnWidth = 150,
  });

  final List<Widget> children;
  final int minimumColumns;
  final double minimumColumnWidth;

  static const double _spacing = 16;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final fittingColumns = (constraints.maxWidth / minimumColumnWidth)
            .floor();
        final columns = fittingColumns.clamp(minimumColumns, children.length);
        final columnWidth =
            (constraints.maxWidth - _spacing * (columns - 1)) / columns;

        return Wrap(
          spacing: _spacing,
          runSpacing: _spacing,
          children: [
            for (final child in children)
              SizedBox(width: columnWidth, child: child),
          ],
        );
      },
    );
  }
}
