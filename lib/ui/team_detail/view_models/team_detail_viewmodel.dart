import 'package:le_mans_rollers_live_app/domain/models/laps/lap.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team_detail.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team_insights.dart';
import 'package:le_mans_rollers_live_app/domain/use_cases/team_detail/team_detail_usecase.dart';
import 'package:le_mans_rollers_live_app/ui/core/editions/edition_resource_notifier.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/live_resource.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/race_event_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/ranking_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides a team of the displayed edition with its laps from its dossard, kept up to date while a screen displays it.
///
/// The data is null once loaded when no team wears the dossard.
final teamDetailControllerProvider = NotifierProvider.autoDispose
    .family<TeamDetailController, LiveResource<TeamDetail?>, String>(
      TeamDetailController.new,
    );

/// Used until the event tells at which pace its timing data changes.
const _defaultRefreshInterval = Duration(seconds: 10);

class TeamDetailController extends EditionResourceNotifier<TeamDetail?> {
  TeamDetailController(this.dossard);

  final String dossard;

  @override
  Duration get refreshInterval {
    return ref.read(raceEventControllerProvider).data?.refreshInterval ??
        _defaultRefreshInterval;
  }

  @override
  Future<TeamDetail?> load() {
    return ref
        .read(teamDetailUseCaseProvider)
        .getTeamDetail(dossard, year: editionYear);
  }
}

/// Provides the pace of a team, computed again only when its laps change.
final lapStatisticsProvider = Provider.autoDispose
    .family<LapStatistics, String>((ref, dossard) {
      final laps = ref.watch(
        teamDetailControllerProvider(
          dossard,
        ).select((teamDetail) => teamDetail.data?.laps),
      );

      return ref
          .watch(teamDetailUseCaseProvider)
          .computeLapStatistics(laps ?? const <Lap>[]);
    });

/// Provides the neighbors of a team in the ranking of its race.
final teamGapsProvider = Provider.autoDispose.family<TeamGaps, String>((
  ref,
  dossard,
) {
  final team = ref.watch(
    teamDetailControllerProvider(
      dossard,
    ).select((teamDetail) => teamDetail.data?.team),
  );
  final teams = ref.watch(
    rankingControllerProvider.select((ranking) => ranking.data),
  );

  if (team == null || teams == null) {
    return const TeamGaps(ahead: null, behind: null);
  }

  /* The team of the ranking is used: both sides of a gap must come from the same refresh */
  final rankedTeam = teams.cast<Team?>().firstWhere(
    (candidate) => candidate?.dossard == dossard,
    orElse: () => null,
  );

  return ref
      .watch(teamDetailUseCaseProvider)
      .computeGaps(rankedTeam ?? team, teams);
});
