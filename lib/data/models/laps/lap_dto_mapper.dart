import 'package:le_mans_roller_live_app/data/models/laps/lap_dto.dart';
import 'package:le_mans_roller_live_app/domain/models/laps/lap.dart';

extension LapDtoMapper on LapDto {
  Lap toDomain() {
    return Lap(
      dossard: dossard,
      pidTeam: pidTeam,
      lapNumber: lapNumber,
      totalTime: totalTime,
      lapTime: lapTime,
    );
  }
}
