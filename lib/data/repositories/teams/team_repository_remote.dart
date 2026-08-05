import 'package:flutter/material.dart';
import 'package:le_mans_roller_live_app/data/models/pagination/pagination_dto.dart';
import 'package:le_mans_roller_live_app/data/models/team_with_pagination/team_with_pagination_dto.dart';
import 'package:le_mans_roller_live_app/data/services/api/teams/team_api_client.dart';

/// Repository interface for operations data.
class TeamRepositoryRemote {
  const TeamRepositoryRemote({required this.teamApiClient});

  final TeamApiClient teamApiClient;

  /// Fetches a list of operations from the remote API.
  Future<TeamWithPaginationDto> getTeamWithPagination() async {
    // final operationsDtoList = await operationApiClient.getOperations();
    // return operationsDtoList
    //     .map((operation) => OperationDto.fromJson(operation))
    //     .toList();

    try {
      final tmp = await teamApiClient.getTeamWithPagination();
      debugPrint('TeamRepositoryRemote.getTeamWithPagination() called, returning');
      return tmp;
    } catch (e) {
      debugPrint('Error in TeamRepositoryRemote.getTeamWithPagination(): $e');
      rethrow;
    }

    // return TeamWithPaginationDto(
    //   data: [],
    //   pagination: PaginationDto(
    //     page: 1,
    //     limit: 0,
    //     totalItems: 0,
    //     totalPages: 0,
    //     hasNextPage: false,
    //     hasPreviousPage: false,
    //   ),
    // );
  }
}
