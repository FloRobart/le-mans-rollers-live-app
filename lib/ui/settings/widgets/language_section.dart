import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/l10n/app_localizations.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';
import 'package:le_mans_rollers_live_app/ui/settings/widgets/settings_section.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Section of the settings choosing the language of the application.
///
/// The languages listed are the ones the application is translated in: adding a translation
/// file adds a language here without changing this widget.
class LanguageSection extends ConsumerWidget {
  const LanguageSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedLocale = ref.watch(localeControllerProvider);
    final localeController = ref.read(localeControllerProvider.notifier);

    return SettingsSection(
      icon: Icons.translate_rounded,
      title: context.l10n.settingsLanguage,
      contentPadding: const EdgeInsets.only(bottom: 8),
      child: Column(
        children: [
          _LanguageTile(
            name: context.l10n.languageSystem,
            isSelected: selectedLocale == null,
            onTap: () => localeController.setLocale(null),
          ),
          for (final locale in AppLocalizations.supportedLocales)
            _LanguageTile(
              name: languageNames[locale.languageCode] ?? locale.languageCode,
              isSelected: selectedLocale?.languageCode == locale.languageCode,
              onTap: () => localeController.setLocale(locale),
            ),
        ],
      ),
    );
  }
}

class _LanguageTile extends StatelessWidget {
  const _LanguageTile({
    required this.name,
    required this.isSelected,
    required this.onTap,
  });

  final String name;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      onTap: onTap,
      selected: isSelected,
      selectedColor: context.colors.onSurface,
      title: Text(
        name,
        style: context.textStyles.bodyLarge?.copyWith(
          fontWeight: isSelected ? FontWeight.w700 : null,
        ),
      ),
      trailing: isSelected
          ? Icon(Icons.check_rounded, color: context.colors.primary)
          : null,
    );
  }
}
