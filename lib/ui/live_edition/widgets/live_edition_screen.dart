import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/domain/models/live_edition/live_edition.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/centered_content.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/state_views.dart';
import 'package:le_mans_rollers_live_app/ui/live_edition/view_models/live_edition_viewmodel.dart';
import 'package:le_mans_rollers_live_app/ui/live_edition/widgets/live_edition_form.dart';
import 'package:le_mans_rollers_live_app/ui/live_edition/widgets/timing_state_card.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Screen of the administrators: which edition is live and where its results are read.
class LiveEditionScreen extends ConsumerWidget {
  const LiveEditionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final liveEdition = ref.watch(liveEditionViewModelProvider);

    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.liveEditionTitle)),
      body: switch (liveEdition) {
        AsyncValue(value: final edition?) => _buildSettings(ref, edition),
        AsyncValue(isLoading: true) => const LoadingView(),
        AsyncValue(hasError: true) => LoadingErrorView(
          onRetry: () => ref.invalidate(liveEditionViewModelProvider),
        ),
        _ => MessageView(
          icon: Icons.lock_outline_rounded,
          title: context.l10n.administratorsOnly,
          hint: context.l10n.administratorsOnlyHint,
        ),
      },
    );
  }

  Widget _buildSettings(WidgetRef ref, LiveEdition liveEdition) {
    return CenteredContent(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          TimingStateCard(
            liveEdition: liveEdition,
            onRefresh: () => ref.invalidate(liveEditionViewModelProvider),
          ),
          const SizedBox(height: 16),
          LiveEditionForm(settings: liveEdition.settings),
        ],
      ),
    );
  }
}
