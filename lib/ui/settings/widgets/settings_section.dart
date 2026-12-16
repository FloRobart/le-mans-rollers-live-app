import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';

/// Card of the settings screen: an icon and a title above the content of the section.
class SettingsSection extends StatelessWidget {
  const SettingsSection({
    super.key,
    required this.icon,
    required this.title,
    required this.child,
    this.contentPadding = const EdgeInsets.fromLTRB(16, 0, 16, 16),
  });

  final IconData icon;
  final String title;
  final Widget child;

  /// Space around the content, to remove for a content made of full width tiles.
  final EdgeInsetsGeometry contentPadding;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Row(
              children: [
                Icon(icon, size: 20, color: context.colors.onSurfaceVariant),
                const SizedBox(width: 10),
                Text(title, style: context.textStyles.titleMedium),
              ],
            ),
          ),
          Padding(padding: contentPadding, child: child),
        ],
      ),
    );
  }
}
