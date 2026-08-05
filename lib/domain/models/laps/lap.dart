import 'package:freezed_annotation/freezed_annotation.dart';

part 'lap.freezed.dart';

@freezed
abstract class Lap with _$Lap {
  const factory Lap({
    required String dossard,
    required String pidTeam,
    required int lapNumber,
    required String totalTime,
    required String lapTime,
  }) = _Lap;
}
