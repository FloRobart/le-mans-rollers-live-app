import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/centered_content.dart';
import 'package:le_mans_rollers_live_app/ui/settings/widgets/about_section.dart';
import 'package:le_mans_rollers_live_app/ui/settings/widgets/account_section.dart';
import 'package:le_mans_rollers_live_app/ui/settings/widgets/administration_section.dart';
import 'package:le_mans_rollers_live_app/ui/settings/widgets/language_section.dart';
import 'package:le_mans_rollers_live_app/ui/settings/widgets/theme_section.dart';

/// Screen of the settings: language, theme, account and information about the application.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static const _sectionSpacing = SizedBox(height: 12);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.navSettings)),
      body: CenteredContent(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
          children: const [
            LanguageSection(),
            _sectionSpacing,
            ThemeSection(),
            _sectionSpacing,
            AccountSection(),
            _sectionSpacing,
            AdministrationSection(),
            AboutSection(),
          ],
        ),
      ),
    );
  }
}
