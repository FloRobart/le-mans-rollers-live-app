import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/theme_controller.dart';
import 'package:le_mans_rollers_live_app/ui/settings/widgets/settings_section.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Section of the settings choosing the theme: the one of the system, light or dark.
class ThemeSection extends ConsumerWidget {
  const ThemeSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedThemeMode = ref.watch(themeControllerProvider);

    return SettingsSection(
      icon: Icons.palette_outlined,
      title: context.l10n.settingsTheme,
      child: SegmentedButton<ThemeMode>(
        showSelectedIcon: false,
        segments: [
          ButtonSegment(
            value: ThemeMode.system,
            icon: const Icon(Icons.brightness_auto_outlined),
            label: Text(context.l10n.themeSystem),
          ),
          ButtonSegment(
            value: ThemeMode.light,
            icon: const Icon(Icons.light_mode_outlined),
            label: Text(context.l10n.themeLight),
          ),
          ButtonSegment(
            value: ThemeMode.dark,
            icon: const Icon(Icons.dark_mode_outlined),
            label: Text(context.l10n.themeDark),
          ),
        ],
        selected: {selectedThemeMode},
        onSelectionChanged: (selection) =>
            ref.read(themeControllerProvider.notifier).setMode(selection.first),
      ),
    );
  }
}
