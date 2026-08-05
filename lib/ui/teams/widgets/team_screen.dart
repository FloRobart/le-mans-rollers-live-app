import 'package:le_mans_roller_live_app/ui/core/ui/widgets/base_app.dart';
import 'package:le_mans_roller_live_app/ui/teams/view_models/team_viewmodel.dart';
import 'package:le_mans_roller_live_app/ui/teams/widgets/team_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Écran d'accueil de l'application.
class TeamScreen extends ConsumerWidget {
  const TeamScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    /// Affiche l'écran des opérations
    return BaseApp(
      onRefresh: () async {
        await ref.read(teamViewModelProvider.notifier).refresh();
      },
      body: TeamBody(),
    );
  }
}
