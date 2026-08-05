// ==========================================
// FILE: lib/ui/teams/widgets/team_body.dart
// ==========================================
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:le_mans_roller_live_app/domain/models/team_with_pagination/team_with_pagination.dart';
import 'package:le_mans_roller_live_app/ui/teams/view_models/team_viewmodel.dart';
import 'package:le_mans_roller_live_app/ui/teams/widgets/team_card.dart';

/// Corp de l'écran d'accueil de l'application.
class TeamBody extends ConsumerWidget {
  const TeamBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Écoute de l'état de la requête via le ViewModel
    final AsyncValue<TeamWithPagination> asyncTeamWithPagination = ref.watch(
      teamViewModelProvider,
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // ----------------------------------------------------
        // HEADER : Barre de recherche et Filtres 
        // ----------------------------------------------------
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Row(
            children: [
              const Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Rechercher un dossard ou une équipe...',
                    prefixIcon: Icon(Icons.search, color: Colors.grey),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                icon: const Icon(Icons.filter_list),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.sort),
                onPressed: () {},
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        // ----------------------------------------------------
        // LISTE DES ÉQUIPES
        // ----------------------------------------------------
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: asyncTeamWithPagination.when(
            data: (teamWithPagination) {
              final teams = teamWithPagination.data;

              if (teams.isEmpty) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(32.0),
                    child: Text('Aucune équipe trouvée', style: TextStyle(color: Colors.white)),
                  ),
                );
              }

              // Utilisation de shrinkWrap et NeverScrollableScrollPhysics 
              // pour s'adapter au parent (probablement un scrollView dans BaseApp)
              return ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                itemCount: teams.length,
                itemBuilder: (context, index) {
                  final team = teams[index];
                  return TeamCard(
                    team: team,
                    isClickable: true,
                    onTap: () {
                      context.push('/team/${team.dossard}', extra: team);
                    },
                  );
                },
              );
            },
            error: (error, stackTrace) => Center(
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Text(
                  'Erreur de chargement des données :\n$error',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Color(0xFFFF3366)),
                ),
              ),
            ),
            loading: () => const Center(
              child: Padding(
                padding: EdgeInsets.all(32.0),
                child: CircularProgressIndicator(color: Color(0xFFFFE600)),
              ),
            ),
          ),
        ),

        const SizedBox(height: 96),
      ],
    );
  }
}
