import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/domain/models/live_edition/live_edition.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';

/// Tells what RaceResult provides with the saved settings: a wrong address is visible at once.
class TimingStateCard extends StatelessWidget {
  const TimingStateCard({
    super.key,
    required this.liveEdition,
    required this.onRefresh,
  });

  final LiveEdition liveEdition;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    final teamsCount = liveEdition.teamsCount;
    final (icon, message) = switch (liveEdition.timingState) {
      TimingState.available => (
        Icons.check_circle_outline_rounded,
        context.l10n.timingAvailable(teamsCount),
      ),
      TimingState.lapsUnavailable => (
        Icons.warning_amber_rounded,
        context.l10n.timingLapsUnavailable(teamsCount),
      ),
      TimingState.unavailable => (
        Icons.error_outline_rounded,
        context.l10n.timingUnavailable,
      ),
      TimingState.over => (Icons.history_rounded, context.l10n.timingOver),
    };
    final isFailing = liveEdition.timingState == TimingState.unavailable;

    return Card(
      child: ListTile(
        leading: Icon(icon, color: isFailing ? context.colors.error : null),
        title: Text(message, style: context.textStyles.bodyMedium),
        trailing: IconButton(
          onPressed: onRefresh,
          tooltip: context.l10n.refresh,
          icon: const Icon(Icons.refresh_rounded),
        ),
      ),
    );
  }
}
