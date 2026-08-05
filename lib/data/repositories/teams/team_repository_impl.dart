import 'package:le_mans_roller_live_app/data/models/team_with_pagination/team_with_pagination_dto.dart';
import 'package:le_mans_roller_live_app/data/models/team_with_pagination/team_with_pagination_dto_mapper.dart';
import 'package:le_mans_roller_live_app/data/repositories/teams/team_repository.dart';
import 'package:le_mans_roller_live_app/data/repositories/teams/team_repository_remote.dart';
import 'package:le_mans_roller_live_app/domain/models/team_with_pagination/team_with_pagination.dart';

/// Repository interface for operations data.
class TeamRepositoryImpl implements TeamRepository {
  final TeamRepositoryRemote remote;

  TeamRepositoryImpl({required this.remote});

  /// Fetches a list of operations from the remote API.
  @override
  Future<TeamWithPagination> getTeamWithPagination() async {
    TeamWithPaginationDto teamWithPaginationDtoList = await remote.getTeamWithPagination();

    return teamWithPaginationDtoList.toDomain();
  }
}
