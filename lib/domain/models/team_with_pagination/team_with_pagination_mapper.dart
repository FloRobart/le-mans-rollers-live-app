import 'package:le_mans_roller_live_app/data/models/team_with_pagination/team_with_pagination_dto.dart';
import 'package:le_mans_roller_live_app/domain/models/team_with_pagination/team_with_pagination.dart';
import 'package:le_mans_roller_live_app/domain/models/teams/team_mapper.dart';
import 'package:le_mans_roller_live_app/domain/models/pagination/pagination_mapper.dart';

extension TeamWithPaginationMapper on TeamWithPagination {
	TeamWithPaginationDto toDto() {
		return TeamWithPaginationDto(
			data: data.map((e) => e.toDto()).toList(),
			pagination: pagination.toDto(),
		);
	}
}

