import 'package:le_mans_roller_live_app/data/services/api/teams/team_api_client.dart';
import 'package:le_mans_roller_live_app/data/repositories/teams/team_repository_impl.dart';
import 'package:le_mans_roller_live_app/data/repositories/teams/team_repository_remote.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:le_mans_roller_live_app/domain/models/team_with_pagination/team_with_pagination.dart';

/// Fournit une instance asynchrone d'[TeamRepository].
final teamRepositoryProvider = Provider<TeamRepository>((ref) {
  final remote = TeamRepositoryRemote(
    teamApiClient: ref.read(teamApiClientProvider),
  );

  return TeamRepositoryImpl(remote: remote);
});

/// Repository interface for operations data.
abstract class TeamRepository {
  Future<TeamWithPagination> getTeamWithPagination();
}
