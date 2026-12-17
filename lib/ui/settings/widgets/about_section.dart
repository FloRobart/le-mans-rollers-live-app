import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/config/app_config.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/race_event_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';
import 'package:le_mans_rollers_live_app/ui/settings/widgets/settings_section.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Section of the settings telling which application and which event the user is looking at.
class AboutSection extends ConsumerWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final eventName = ref.watch(
      raceEventControllerProvider.select((raceEvent) => raceEvent.data?.name),
    );
    final mutedStyle = context.textStyles.bodyMedium?.copyWith(
      color: context.colors.onSurfaceVariant,
    );

    return SettingsSection(
      icon: Icons.info_outline_rounded,
      title: context.l10n.settingsAbout,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppConfig.appName,
            style: context.textStyles.bodyLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          if (eventName != null) ...[
            const SizedBox(height: 2),
            Text(eventName, style: mutedStyle),
          ],
          if (AppConfig.appVersion.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(context.l10n.version(AppConfig.appVersion), style: mutedStyle),
          ],
        ],
      ),
    );
  }
}
