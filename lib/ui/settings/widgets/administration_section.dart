import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:le_mans_rollers_live_app/routing/routes.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/live_edition/view_models/live_edition_viewmodel.dart';
import 'package:le_mans_rollers_live_app/ui/settings/widgets/settings_section.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Section of the settings reserved to the administrators, invisible for everyone else.
class AdministrationSection extends ConsumerWidget {
  const AdministrationSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isAdministrator = ref.watch(
      liveEditionViewModelProvider.select(
        (liveEdition) => liveEdition.value != null,
      ),
    );
    if (!isAdministrator) {
      return const SizedBox.shrink();
    }

    return Padding(
      /* Included here, so that the hidden section leaves no empty space */
      padding: const EdgeInsets.only(bottom: 12),
      child: SettingsSection(
        icon: Icons.admin_panel_settings_outlined,
        title: context.l10n.settingsAdministration,
        contentPadding: EdgeInsets.zero,
        child: ListTile(
          title: Text(context.l10n.liveEditionTitle),
          subtitle: Text(context.l10n.liveEditionHint),
          trailing: const Icon(Icons.chevron_right_rounded),
          onTap: () => context.push(AppRoutes.liveEdition),
        ),
      ),
    );
  }
}
