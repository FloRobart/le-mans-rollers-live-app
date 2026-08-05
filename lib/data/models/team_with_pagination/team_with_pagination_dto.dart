import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:le_mans_roller_live_app/data/models/pagination/pagination_dto.dart';
import 'package:le_mans_roller_live_app/data/models/teams/team_dto.dart';

part 'team_with_pagination_dto.freezed.dart';
part 'team_with_pagination_dto.g.dart';

@freezed
abstract class TeamWithPaginationDto with _$TeamWithPaginationDto {
  const factory TeamWithPaginationDto({
    required List<TeamDto> data,
    required PaginationDto pagination,
  }) = _TeamWithPaginationDto;

  factory TeamWithPaginationDto.fromJson(Map<String, dynamic> json) =>
      _$TeamWithPaginationDtoFromJson(json);
}
