import 'package:le_mans_rollers_live_app/data/repositories/teams/team_repository_impl.dart';
import 'package:le_mans_rollers_live_app/data/repositories/teams/team_repository_remote.dart';
import 'package:le_mans_rollers_live_app/data/services/api/teams/team_api_client.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team_detail.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [TeamRepository].
final teamRepositoryProvider = Provider<TeamRepository>((ref) {
  final remote = TeamRepositoryRemote(
    teamApiClient: ref.read(teamApiClientProvider),
  );

  return TeamRepositoryImpl(remote: remote);
});

/// Repository interface for the teams and their laps.
abstract class TeamRepository {
  /// Gets every team of an edition, in the order of the ranking.
  ///
  /// Without [year], the teams of the live edition are returned.
  Future<List<Team>> getTeams({int? year});

  /// Gets a team of an edition with all its laps, null when no team wears [dossard].
  ///
  /// Without [year], the team of the live edition is returned.
  Future<TeamDetail?> getTeamDetail(String dossard, {int? year});
}
