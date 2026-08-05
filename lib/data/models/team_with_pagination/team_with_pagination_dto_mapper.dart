import 'package:le_mans_roller_live_app/data/models/pagination/pagination_dto_mapper.dart';
import 'package:le_mans_roller_live_app/data/models/team_with_pagination/team_with_pagination_dto.dart';
import 'package:le_mans_roller_live_app/data/models/teams/team_dto_mapper.dart';
import 'package:le_mans_roller_live_app/domain/models/team_with_pagination/team_with_pagination.dart';

extension TeamWithPaginationDtoMapper on TeamWithPaginationDto {
  TeamWithPagination toDomain() {
    return TeamWithPagination(
      data: data.map((e) => e.toDomain()).toList(),
      pagination: pagination.toDomain(),
    );
  }
}
