import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:le_mans_roller_live_app/domain/models/teams/team.dart';
import 'package:le_mans_roller_live_app/domain/models/pagination/pagination.dart';

part 'team_with_pagination.freezed.dart';

@freezed
abstract class TeamWithPagination with _$TeamWithPagination {
	const factory TeamWithPagination({
		required List<Team> data,
		required Pagination pagination,
	}) = _TeamWithPagination;
}

