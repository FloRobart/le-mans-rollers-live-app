import 'package:flutter/material.dart';
import 'package:le_mans_roller_live_app/domain/models/teams/team.dart';
import 'package:le_mans_roller_live_app/domain/models/laps/lap.dart';
import 'package:le_mans_roller_live_app/ui/teams/widgets/team_card.dart';

class TeamDetailScreen extends StatelessWidget {
  final Team team;

  const TeamDetailScreen({super.key, required this.team});

  @override
  Widget build(BuildContext context) {
    // Inversion de la liste pour avoir les tours les plus récents en haut
    final List<Lap> reversedLaps = team.laps.reversed.toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(team.teamName),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              // Réutilisation du composant TeamCard en mode "non-cliquable"
              child: TeamCard(
                team: team,
                isClickable: false,
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text(
                'Historique des Tours',
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: reversedLaps.length,
              itemBuilder: (context, index) {
                final currentLap = reversedLaps[index];
                
                // L'élément précédent chronologiquement se trouve à l'index (index + 1)
                final previousLap = (index + 1 < reversedLaps.length) ? reversedLaps[index + 1] : null;

                final Color lapTimeColor = _getLapTimeColor(
                  currentLapTimeStr: currentLap.lapTime,
                  previousLapTimeStr: previousLap?.lapTime,
                );

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
                  color: const Color(0xFF1E1E1E),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFF00B4D8).withValues(alpha: 0.2),
                      child: Text(
                        'T${currentLap.lapNumber}', // À adapter selon le nom de la propriété dans Lap
                        style: const TextStyle(color: Color(0xFF00B4D8), fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                    ),
                    title: Text(
                      currentLap.lapTime,
                      style: TextStyle(
                        color: lapTimeColor,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                    subtitle: Text(
                      'Heure : ${currentLap.totalTime}', // À adapter selon ton modèle Lap
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                    trailing: previousLap != null
                        ? _buildDeltaBadge(
                            currentLapTimeStr: currentLap.lapTime,
                            previousLapTimeStr: previousLap.lapTime,
                          )
                        : const SizedBox.shrink(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Color _getLapTimeColor({required String currentLapTimeStr, String? previousLapTimeStr}) {
    if (previousLapTimeStr == null) return Colors.white;

    final currentDuration = _parseDuration(currentLapTimeStr);
    final previousDuration = _parseDuration(previousLapTimeStr);

    if (currentDuration == null || previousDuration == null) return Colors.white;

    if (currentDuration < previousDuration) return const Color(0xFF00E676);
    if (currentDuration > previousDuration) return const Color(0xFFFF3366);
    return Colors.white;
  }

  Widget _buildDeltaBadge({required String currentLapTimeStr, required String previousLapTimeStr}) {
    final currentDuration = _parseDuration(currentLapTimeStr);
    final previousDuration = _parseDuration(previousLapTimeStr);

    if (currentDuration == null || previousDuration == null) return const SizedBox.shrink();

    final diffSeconds = currentDuration.inSeconds - previousDuration.inSeconds;

    if (diffSeconds == 0) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(6)),
        child: const Text('=', style: TextStyle(color: Colors.white70, fontSize: 12)),
      );
    }

    final isFaster = diffSeconds < 0;
    final absDiff = diffSeconds.abs();
    final formattedDiff = '${isFaster ? "-" : "+"}${absDiff ~/ 60}:${(absDiff % 60).toString().padLeft(2, '0')}';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: (isFaster ? const Color(0xFF00E676) : const Color(0xFFFF3366)).withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        formattedDiff,
        style: TextStyle(
          color: isFaster ? const Color(0xFF00E676) : const Color(0xFFFF3366),
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  Duration? _parseDuration(String timeStr) {
    try {
      final parts = timeStr.split(':');
      if (parts.length == 2) {
        final secParts = parts[1].split('.');
        return Duration(minutes: int.parse(parts[0]), seconds: int.parse(secParts[0]));
      }
    } catch (_) {}
    return null;
  }
}
