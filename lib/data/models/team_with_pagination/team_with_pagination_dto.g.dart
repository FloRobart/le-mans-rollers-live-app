// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team_with_pagination_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TeamWithPaginationDto _$TeamWithPaginationDtoFromJson(
  Map<String, dynamic> json,
) => _TeamWithPaginationDto(
  data: (json['data'] as List<dynamic>)
      .map((e) => TeamDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  pagination: PaginationDto.fromJson(
    json['pagination'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$TeamWithPaginationDtoToJson(
  _TeamWithPaginationDto instance,
) => <String, dynamic>{
  'data': instance.data,
  'pagination': instance.pagination,
};
