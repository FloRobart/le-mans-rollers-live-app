import 'package:le_mans_roller_live_app/data/models/pagination/pagination_dto.dart';
import 'package:le_mans_roller_live_app/domain/models/pagination/pagination.dart';

extension PaginationMapper on Pagination {
	PaginationDto toDto() {
		return PaginationDto(
			page: page,
			limit: limit,
			totalItems: totalItems,
			totalPages: totalPages,
			hasNextPage: hasNextPage,
			hasPreviousPage: hasPreviousPage,
		);
	}
}

