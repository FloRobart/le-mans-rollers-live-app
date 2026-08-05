import 'package:flutter/material.dart';
import 'package:le_mans_roller_live_app/domain/models/team_with_pagination/team_with_pagination.dart';
import 'package:le_mans_roller_live_app/domain/use_cases/teams/team_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provider d'etat asynchrone pour les operations de l'ecran d'accueil.
final teamViewModelProvider =
    AsyncNotifierProvider<TeamViewModel, TeamWithPagination>(
      TeamViewModel.new,
    );

/// ViewModel pour l'ecran d'accueil.
class TeamViewModel extends AsyncNotifier<TeamWithPagination> {
  late final TeamUseCase _useCase;

  @override
  Future<TeamWithPagination> build() async {
    _useCase = ref.read(teamUseCaseProvider);
    final tmp = _useCase.getTeamWithPagination();
    debugPrint('TeamViewModel.build() called, returning');
    return tmp;
  }

  /// Recharge la liste complete depuis la source de donnees.
  Future<void> refresh() async {
    state = const AsyncLoading();
    state = AsyncData(await _useCase.getTeamWithPagination());
  }
}
