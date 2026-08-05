import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:le_mans_roller_live_app/domain/models/laps/lap.dart';
import 'package:le_mans_roller_live_app/utils/parse_time.dart';

part 'team.freezed.dart';

@freezed
abstract class Team with _$Team {
  const Team._();

  const factory Team({
    required String dossard,
    required String pidTeam,
    required int generalRank,
    required String teamName,
    required String nationalityImage,
    required int lapsCount,
    required double distance,
    required double averageSpeed,
    required String totalTime,
    required String category,
    required List<Lap> laps,
  }) = _Team;

  // Helper to get the last lap time
  String get lastLapTime => laps.isNotEmpty ? laps.last.lapTime : "--:--.--";

  // Définition de la couleur selon la catégorie
  Color get categoryColor {
    String cat = category.toLowerCase();
    if (cat.contains('24h')) return const Color(0xFFFFE600); // Jaune
    if (cat.contains('12h')) return const Color(0xFFFF9500); // Orange
    if (cat.contains('6h')) return const Color(0xFF00B4D8);  // Cyan
    return Colors.white;
  }

  // Vérifie si la course est terminée selon la catégorie
  bool get isRaceFinished {
    Duration total = parseTime(totalTime);
    Duration limit = const Duration(hours: 24);
    if (category.toLowerCase().contains('12h')) limit = const Duration(hours: 12);
    if (category.toLowerCase().contains('6h')) limit = const Duration(hours: 6);
    return total >= limit;
  }

  // Calcul du delta de temps en secondes entre le dernier tour et l'avant-dernier
  double get deltaSeconds {
    if (laps.length < 2) return 0.0;
    Duration last = parseTime(laps.last.lapTime);
    Duration prev = parseTime(laps[laps.length - 2].lapTime);
    return (last.inMilliseconds - prev.inMilliseconds) / 1000.0;
  }

  // Formatage du delta (+/- 00:00.00)
  String get formattedDelta {
    if (laps.length < 2) return "";
    double diff = deltaSeconds;
    String sign = diff > 0 ? "+" : "-";
    Duration absDiff = Duration(milliseconds: (diff.abs() * 1000).round());
    String min = absDiff.inMinutes > 0 ? "${absDiff.inMinutes.toString().padLeft(2, '0')}:" : "";
    String sec = (absDiff.inSeconds.remainder(60)).toString().padLeft(2, '0');
    String ms = ((absDiff.inMilliseconds.remainder(1000)) ~/ 10).toString().padLeft(2, '0');
    return "$sign$min$sec.$ms";
  }
}
