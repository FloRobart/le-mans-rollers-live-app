import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:le_mans_rollers_live_app/routing/routes.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';
import 'package:le_mans_rollers_live_app/ui/settings/view_models/account_viewmodel.dart';
import 'package:le_mans_rollers_live_app/ui/settings/widgets/settings_section.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Section of the settings about the optional account, only used to keep the favorite teams.
class AccountSection extends ConsumerWidget {
  const AccountSection({super.key});

  Future<void> _signOutEverywhere(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    final errorMessage = context.l10n.loadingErrorHint;

    final isSignedOut = await ref.read(accountViewModelProvider).logoutAll();
    if (!isSignedOut) {
      messenger.showSnackBar(SnackBar(content: Text(errorMessage)));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final email = ref.watch(accountEmailProvider);

    return SettingsSection(
      icon: Icons.person_outline_rounded,
      title: context.l10n.settingsAccount,
      child: email == null
          ? _buildSignedOut(context)
          : _buildSignedIn(context, ref, email),
    );
  }

  Widget _buildSignedOut(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          context.l10n.accountSignedOutHint,
          style: context.textStyles.bodyMedium?.copyWith(
            color: context.colors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: () => context.push(AppRoutes.login),
          icon: const Icon(Icons.login_rounded),
          label: Text(context.l10n.signIn),
        ),
      ],
    );
  }

  Widget _buildSignedIn(BuildContext context, WidgetRef ref, String email) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          context.l10n.accountSignedInAs(email),
          style: context.textStyles.bodyMedium,
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: ref.read(accountViewModelProvider).logout,
          icon: const Icon(Icons.logout_rounded),
          label: Text(context.l10n.signOut),
        ),
        const SizedBox(height: 4),
        TextButton(
          onPressed: () => _signOutEverywhere(context, ref),
          child: Text(context.l10n.signOutEverywhere),
        ),
      ],
    );
  }
}
