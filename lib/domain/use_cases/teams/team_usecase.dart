import 'package:flutter/material.dart';
import 'package:le_mans_roller_live_app/data/repositories/teams/team_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:le_mans_roller_live_app/domain/models/team_with_pagination/team_with_pagination.dart';

/// Fournit une instance de [TeamUseCase].
final teamUseCaseProvider = Provider<TeamUseCase>((ref) {
  final teamRepository = ref.read(teamRepositoryProvider);

  return TeamUseCase(teamRepository: teamRepository);
});

/// Use case class for the home screen
class TeamUseCase {
  TeamUseCase({required this.teamRepository});

  final TeamRepository teamRepository;

  /*=====*/
  /* GET */
  /*=====*/
  /// Fetches a list of operations from the repository.
  Future<TeamWithPagination> getTeamWithPagination() {
    final tmp = teamRepository.getTeamWithPagination();
    debugPrint('TeamUseCase.getTeamWithPagination() called, returning');
    return tmp;
  }
}
