// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'team_with_pagination_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TeamWithPaginationDto {

 List<TeamDto> get data; PaginationDto get pagination;
/// Create a copy of TeamWithPaginationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeamWithPaginationDtoCopyWith<TeamWithPaginationDto> get copyWith => _$TeamWithPaginationDtoCopyWithImpl<TeamWithPaginationDto>(this as TeamWithPaginationDto, _$identity);

  /// Serializes this TeamWithPaginationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeamWithPaginationDto&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.pagination, pagination) || other.pagination == pagination));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),pagination);

@override
String toString() {
  return 'TeamWithPaginationDto(data: $data, pagination: $pagination)';
}


}

/// @nodoc
abstract mixin class $TeamWithPaginationDtoCopyWith<$Res>  {
  factory $TeamWithPaginationDtoCopyWith(TeamWithPaginationDto value, $Res Function(TeamWithPaginationDto) _then) = _$TeamWithPaginationDtoCopyWithImpl;
@useResult
$Res call({
 List<TeamDto> data, PaginationDto pagination
});


$PaginationDtoCopyWith<$Res> get pagination;

}
/// @nodoc
class _$TeamWithPaginationDtoCopyWithImpl<$Res>
    implements $TeamWithPaginationDtoCopyWith<$Res> {
  _$TeamWithPaginationDtoCopyWithImpl(this._self, this._then);

  final TeamWithPaginationDto _self;
  final $Res Function(TeamWithPaginationDto) _then;

/// Create a copy of TeamWithPaginationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,Object? pagination = null,}) {
  return _then(_self.copyWith(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<TeamDto>,pagination: null == pagination ? _self.pagination : pagination // ignore: cast_nullable_to_non_nullable
as PaginationDto,
  ));
}
/// Create a copy of TeamWithPaginationDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaginationDtoCopyWith<$Res> get pagination {
  
  return $PaginationDtoCopyWith<$Res>(_self.pagination, (value) {
    return _then(_self.copyWith(pagination: value));
  });
}
}


/// Adds pattern-matching-related methods to [TeamWithPaginationDto].
extension TeamWithPaginationDtoPatterns on TeamWithPaginationDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeamWithPaginationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeamWithPaginationDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeamWithPaginationDto value)  $default,){
final _that = this;
switch (_that) {
case _TeamWithPaginationDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeamWithPaginationDto value)?  $default,){
final _that = this;
switch (_that) {
case _TeamWithPaginationDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<TeamDto> data,  PaginationDto pagination)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeamWithPaginationDto() when $default != null:
return $default(_that.data,_that.pagination);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<TeamDto> data,  PaginationDto pagination)  $default,) {final _that = this;
switch (_that) {
case _TeamWithPaginationDto():
return $default(_that.data,_that.pagination);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<TeamDto> data,  PaginationDto pagination)?  $default,) {final _that = this;
switch (_that) {
case _TeamWithPaginationDto() when $default != null:
return $default(_that.data,_that.pagination);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TeamWithPaginationDto implements TeamWithPaginationDto {
  const _TeamWithPaginationDto({required final  List<TeamDto> data, required this.pagination}): _data = data;
  factory _TeamWithPaginationDto.fromJson(Map<String, dynamic> json) => _$TeamWithPaginationDtoFromJson(json);

 final  List<TeamDto> _data;
@override List<TeamDto> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}

@override final  PaginationDto pagination;

/// Create a copy of TeamWithPaginationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeamWithPaginationDtoCopyWith<_TeamWithPaginationDto> get copyWith => __$TeamWithPaginationDtoCopyWithImpl<_TeamWithPaginationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeamWithPaginationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeamWithPaginationDto&&const DeepCollectionEquality().equals(other._data, _data)&&(identical(other.pagination, pagination) || other.pagination == pagination));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_data),pagination);

@override
String toString() {
  return 'TeamWithPaginationDto(data: $data, pagination: $pagination)';
}


}

/// @nodoc
abstract mixin class _$TeamWithPaginationDtoCopyWith<$Res> implements $TeamWithPaginationDtoCopyWith<$Res> {
  factory _$TeamWithPaginationDtoCopyWith(_TeamWithPaginationDto value, $Res Function(_TeamWithPaginationDto) _then) = __$TeamWithPaginationDtoCopyWithImpl;
@override @useResult
$Res call({
 List<TeamDto> data, PaginationDto pagination
});


@override $PaginationDtoCopyWith<$Res> get pagination;

}
/// @nodoc
class __$TeamWithPaginationDtoCopyWithImpl<$Res>
    implements _$TeamWithPaginationDtoCopyWith<$Res> {
  __$TeamWithPaginationDtoCopyWithImpl(this._self, this._then);

  final _TeamWithPaginationDto _self;
  final $Res Function(_TeamWithPaginationDto) _then;

/// Create a copy of TeamWithPaginationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,Object? pagination = null,}) {
  return _then(_TeamWithPaginationDto(
data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<TeamDto>,pagination: null == pagination ? _self.pagination : pagination // ignore: cast_nullable_to_non_nullable
as PaginationDto,
  ));
}

/// Create a copy of TeamWithPaginationDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaginationDtoCopyWith<$Res> get pagination {
  
  return $PaginationDtoCopyWith<$Res>(_self.pagination, (value) {
    return _then(_self.copyWith(pagination: value));
  });
}
}

// dart format on
