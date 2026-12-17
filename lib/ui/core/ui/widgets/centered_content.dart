import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/theme.dart';

/// Keeps its content at a readable width on large screens, centered horizontally.
class CenteredContent extends StatelessWidget {
  const CenteredContent({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AppTheme.maximumContentWidth,
        ),
        child: child,
      ),
    );
  }
}
