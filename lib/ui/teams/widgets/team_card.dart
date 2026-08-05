import 'dart:async';
import 'package:flutter/material.dart';
import 'package:le_mans_roller_live_app/domain/models/teams/team.dart';
import 'package:le_mans_roller_live_app/i18n/app_translations.dart';
import 'package:le_mans_roller_live_app/ui/teams/widgets/team_detail.dart';
import 'package:le_mans_roller_live_app/utils/parse_time.dart';

class TeamCard extends StatefulWidget {
  final Team team;
  final bool isClickable;
  final VoidCallback? onTap;

  const TeamCard({
    super.key,
    required this.team,
    this.isClickable = false,
    this.onTap,
  });

  @override
  State<TeamCard> createState() => _TeamCardState();
}

class _TeamCardState extends State<TeamCard> {
  bool _isHovered = false;
  late Timer _timer;
  Duration _currentLapDuration = Duration.zero;
  Duration _previousLapDuration = Duration.zero;

  @override
  void initState() {
    super.initState();
    _initDurations();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted && !widget.team.isRaceFinished) {
        setState(() {
          _currentLapDuration += const Duration(seconds: 1);
        });
      }
    });
  }

  void _initDurations() {
    // Calcul factice pour l'exemple du chrono en direct
    // Dans la réalité, on utiliserait le timestamp actuel - le timestamp du dernier tour
    _currentLapDuration = const Duration(minutes: 4, seconds: 12); 
    
    if (widget.team.laps.isNotEmpty) {
      _previousLapDuration = _parseDuration(widget.team.lastLapTime) ?? Duration.zero;
    }
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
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

  String _formatLiveDuration(Duration d) {
    String min = d.inMinutes.toString().padLeft(2, '0');
    String sec = (d.inSeconds % 60).toString().padLeft(2, '0');
    return "$min:$sec";
  }

  @override
  Widget build(BuildContext context) {
    final team = widget.team;
    final colors = Theme.of(context).colorScheme;
    
    // On extrait le contenu de la carte dans une variable avec animation
    Widget cardContent = AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
      margin: const EdgeInsets.only(bottom: 8), 
      transform: Matrix4.translationValues(0, _isHovered && widget.isClickable ? -2.0 : 0.0, 0),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(6), 
        border: Border(
          left: BorderSide(color: widget.team.categoryColor, width: 4), 
        ),
        boxShadow: [
          if (_isHovered && widget.isClickable)
            BoxShadow(
              color: widget.team.categoryColor.withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            )
          else
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10.0), 
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 1. Colonne de gauche : Rang et Dossard avec Tooltips
            SizedBox(
              width: 44,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Tooltip(
                    message: AppTranslations.get('tooltip_rank'),
                    child: Text(
                      "${widget.team.generalRank}",
                      style: TextStyle(
                        color: widget.team.categoryColor, // Couleur dynamique selon la catégorie
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Tooltip(
                    message: AppTranslations.get('tooltip_bib'),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.white10,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        widget.team.dossard,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            
            // 2. Colonne centrale : Nom de l'équipe et infos
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Tooltip(
                    message: AppTranslations.get('tooltip_team'),
                    child: Text(
                      widget.team.teamName,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Colors.white,
                      ),
                      maxLines: 1, 
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Tooltip(
                    message: AppTranslations.get('tooltip_cat_laps_dist'),
                    child: Text(
                      "${widget.team.category.split('(').first.trim()} • ${widget.team.lapsCount}${AppTranslations.get('laps_abbr')} • ${widget.team.distance.toStringAsFixed(1)}km",
                      style: TextStyle(
                        color: Colors.grey[400],
                        fontSize: 11,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),

            // 3. Colonne de droite : Chronos et Delta
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (widget.team.isRaceFinished)
                  Row(
                    children: [
                      const Icon(Icons.flag, color: Colors.white, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        AppTranslations.get('finished'),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  )
                else
                  Tooltip(
                    message: AppTranslations.get('tooltip_current_lap'),
                    child: Text(
                      _currentLapDuration.inHours > 0 
                          ? "${_currentLapDuration.inHours.toString().padLeft(2, '0')}:${(_currentLapDuration.inMinutes % 60).toString().padLeft(2, '0')}:${(_currentLapDuration.inSeconds % 60).toString().padLeft(2, '0')}"
                          : "${_currentLapDuration.inMinutes.toString().padLeft(2, '0')}:${(_currentLapDuration.inSeconds % 60).toString().padLeft(2, '0')}",
                      style: TextStyle(
                        color: colors.primary, // Cyan 
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ),
                const SizedBox(height: 2),
                Tooltip(
                  message: AppTranslations.get('tooltip_last_lap'),
                  child: Text(
                    "L-1: ${widget.team.lastLapTime}",
                    style: const TextStyle(
                      color: Colors.white60,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'monospace',
                    ),
                  ),
                ),
                // SI la course est en cours, on affiche le Delta Live. SI elle est finie, on affiche le Delta final L-1 vs L-2.
                if (!widget.team.isRaceFinished && widget.team.lastLapTime != "--:--.--") ...[
                  Builder(
                    builder: (context) {
                      Duration l1Time = parseTime(widget.team.lastLapTime);
                      // Delta en temps réel : Chrono actuel - Temps du dernier tour
                      Duration liveDelta = _currentLapDuration - l1Time;
                      bool isSlower = !liveDelta.isNegative;
                      Duration absDelta = liveDelta.abs();

                      String h = absDelta.inHours > 0 ? "${absDelta.inHours.toString().padLeft(2, '0')}:" : "";
                      String min = (absDelta.inMinutes % 60).toString().padLeft(2, '0');
                      String sec = (absDelta.inSeconds % 60).toString().padLeft(2, '0');
                      String sign = isSlower ? "+" : "-";

                      return Padding(
                        padding: const EdgeInsets.only(top: 2.0),
                        child: Tooltip(
                          message: AppTranslations.get('tooltip_delta'),
                          child: Text(
                            "Δ $sign$h$min:$sec",
                            style: TextStyle(
                              color: isSlower ? Colors.redAccent : Colors.greenAccent,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'monospace',
                            ),
                          ),
                        ),
                      );
                    }
                  ),
                ] else if (widget.team.formattedDelta.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Tooltip(
                    message: AppTranslations.get('tooltip_delta'),
                    child: Text(
                      "Δ ${widget.team.formattedDelta}",
                      style: TextStyle(
                        color: widget.team.deltaSeconds <= 0 ? Colors.greenAccent : Colors.redAccent,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ),
                ]
              ],
            ),
          ],
        ),
      ),
    );

    // Si la carte n'est pas cliquable (ex: déjà dans la page détail), on la retourne telle quelle.
    if (!widget.isClickable) {
      return cardContent;
    }

    // Sinon, on l'enveloppe dans un InkWell pour permettre la navigation
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(6),
        onHover: (hovering) {
          if (mounted) {
            setState(() {
              _isHovered = hovering;
            });
          }
        },
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => TeamDetailScreen(team: widget.team),
            ),
          );
        },
        child: cardContent,
      ),
    );
  }

  Widget _buildStatColumn(String label, String value, {Color? textColor}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 11)),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(color: textColor ?? Colors.white, fontSize: 14, fontWeight: FontWeight.bold, fontFeatures: const [FontFeature.tabularFigures()]),
        ),
      ],
    );
  }

  Widget _buildLiveTimer() {
    final diffSeconds = _currentLapDuration.inSeconds - _previousLapDuration.inSeconds;
    final isSlower = diffSeconds > 0;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        const Text('Chrono en cours', style: TextStyle(color: Color(0xFF00B4D8), fontSize: 11, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Row(
          children: [
            Text(
              _formatLiveDuration(_currentLapDuration),
              style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold, fontFeatures: [FontFeature.tabularFigures()]),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: (isSlower ? const Color(0xFFFF3366) : const Color(0xFF00E676)).withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                '${isSlower ? "+" : "-"}${_formatLiveDuration(Duration(seconds: diffSeconds.abs()))}',
                style: TextStyle(color: isSlower ? const Color(0xFFFF3366) : const Color(0xFF00E676), fontSize: 11, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        )
      ],
    );
  }
}
