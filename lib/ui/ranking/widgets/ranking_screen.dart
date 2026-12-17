import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/ranking_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/app_title.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/centered_content.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/connection_banner.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/state_views.dart';
import 'package:le_mans_rollers_live_app/ui/ranking/widgets/edition_selector.dart';
import 'package:le_mans_rollers_live_app/ui/ranking/widgets/race_header.dart';
import 'package:le_mans_rollers_live_app/ui/ranking/widgets/ranking_list.dart';
import 'package:le_mans_rollers_live_app/ui/ranking/widgets/ranking_search_bar.dart';
import 'package:le_mans_rollers_live_app/ui/ranking/widgets/ranking_sort_button.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Main screen of the application: the ranking of a race, live or of a past edition.
class RankingScreen extends ConsumerWidget {
  const RankingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoaded = ref.watch(
      rankingControllerProvider.select((ranking) => ranking.isLoaded),
    );
    final isLoading = ref.watch(
      rankingControllerProvider.select((ranking) => ranking.isLoading),
    );

    return Scaffold(
      appBar: AppBar(
        title: const AppTitle(),
        actions: const [
          EditionSelector(),
          RankingSortButton(),
          SizedBox(width: 4),
        ],
      ),
      body: CenteredContent(
        child: _buildBody(ref, isLoaded: isLoaded, isLoading: isLoading),
      ),
    );
  }

  Widget _buildBody(
    WidgetRef ref, {
    required bool isLoaded,
    required bool isLoading,
  }) {
    if (isLoading) {
      return const LoadingView();
    }

    if (!isLoaded) {
      return LoadingErrorView(
        onRetry: () => ref.read(rankingControllerProvider.notifier).refresh(),
      );
    }

    return const Column(
      children: [
        ConnectionBanner(),
        RaceHeader(),
        RankingSearchBar(),
        Expanded(child: RankingList()),
      ],
    );
  }
}
