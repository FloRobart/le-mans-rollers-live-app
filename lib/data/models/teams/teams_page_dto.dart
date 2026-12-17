import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:le_mans_rollers_live_app/data/models/teams/team_dto.dart';

part 'teams_page_dto.freezed.dart';
part 'teams_page_dto.g.dart';

/// Position of a page in the paginated ranking sent by the API.
@freezed
abstract class PaginationDto with _$PaginationDto {
  const factory PaginationDto({
    required int page,
    required int totalPages,
    required bool hasNextPage,
  }) = _PaginationDto;

  factory PaginationDto.fromJson(Map<String, dynamic> json) =>
      _$PaginationDtoFromJson(json);
}

/// One page of the ranking sent by the API.
@freezed
abstract class TeamsPageDto with _$TeamsPageDto {
  const factory TeamsPageDto({
    required List<TeamDto> data,
    required PaginationDto pagination,
  }) = _TeamsPageDto;

  factory TeamsPageDto.fromJson(Map<String, dynamic> json) =>
      _$TeamsPageDtoFromJson(json);
}
