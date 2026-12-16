import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:le_mans_rollers_live_app/domain/models/laps/lap.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team.dart';

part 'team_detail.freezed.dart';

/// A team with all the laps it completed, sorted from the first to the last one.
@freezed
abstract class TeamDetail with _$TeamDetail {
  const factory TeamDetail({
    required Team team,
    required List<Lap> laps,
  }) = _TeamDetail;
}
